#!/usr/bin/env bash
set -euo pipefail

TMP_DIR=""
cleanup_tmp_dir() {
  if [ -n "${TMP_DIR:-}" ] && [ -d "$TMP_DIR" ]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup_tmp_dir EXIT

main() {
  local APP_NAME="HDAIPro Studio"
  local REPO="MichaelHuy/hdaipro"
  local INSTALL_DIR="/Applications"
  local TARGET_APP="${INSTALL_DIR}/${APP_NAME}.app"

  if [ "$(uname -s)" != "Darwin" ] && [ "${HDAIPRO_VERIFY_ONLY:-0}" != "1" ]; then
    echo "❌ Script này chỉ dành cho macOS. Vui lòng tải bản Windows/Linux tại:"
    echo "   https://github.com/${REPO}/releases/latest"
    exit 1
  fi

  local ARCH
  ARCH="$(uname -m)"
  # Nếu Terminal đang chạy qua Rosetta 2 trên máy Apple Silicon, tự động lấy bản native arm64
  if [ "$ARCH" = "x86_64" ] && [ "$(sysctl -in sysctl.proc_translated 2>/dev/null || echo 0)" = "1" ]; then
    ARCH="arm64"
  fi

  local TARGET_ARCH
  if [ -n "${HDAIPRO_TARGET_ARCH:-}" ]; then
    case "${HDAIPRO_TARGET_ARCH}" in
      arm64|x64)
        TARGET_ARCH="${HDAIPRO_TARGET_ARCH}"
        ;;
      *)
        echo "❌ Kiến trúc mục tiêu không hợp lệ: ${HDAIPRO_TARGET_ARCH}"
        exit 1
        ;;
    esac
  elif [ "$ARCH" = "arm64" ] || [ "$ARCH" = "aarch64" ]; then
    TARGET_ARCH="arm64"
  else
    TARGET_ARCH="x64"
  fi

  TMP_DIR="$(mktemp -d)"

  # Phân giải tag phiên bản bất biến một lần duy nhất (chống lệch phiên bản giữa bộ cài .zip và SHA256SUMS.txt)
  local RELEASE_TAG="${HDAIPRO_VERSION:-}"
  if [ -n "$RELEASE_TAG" ]; then
    RELEASE_TAG="v${RELEASE_TAG#v}"
  elif [ -z "${HDAIPRO_RELEASE_DOWNLOAD_BASE:-}" ]; then
    local EFFECTIVE_LATEST_URL
    EFFECTIVE_LATEST_URL="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/${REPO}/releases/latest" 2>/dev/null || true)"
    if [[ "$EFFECTIVE_LATEST_URL" =~ /releases/tag/(v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z._-]+)?)$ ]]; then
      RELEASE_TAG="${BASH_REMATCH[1]}"
    else
      echo "❌ LỖI BẢO MẬT: Không thể xác định tag phiên bản chính thức từ GitHub Releases."
      echo "   Vui lòng kiểm tra kết nối mạng hoặc tải trực tiếp tại: https://github.com/${REPO}/releases/latest"
      exit 1
    fi
  else
    RELEASE_TAG="v1.0.1"
  fi

  local DOWNLOAD_BASE="${HDAIPRO_RELEASE_DOWNLOAD_BASE:-https://github.com/${REPO}/releases/download/${RELEASE_TAG}}"
  echo "🔍 Đang chuẩn bị tải ${APP_NAME} ${RELEASE_TAG} cho macOS (${TARGET_ARCH})..."

  local STATIC_ZIP_NAME="HDAIPro-Studio-mac-${TARGET_ARCH}.zip"
  local DOWNLOAD_URL="${DOWNLOAD_BASE}/${STATIC_ZIP_NAME}"

  if [[ "$DOWNLOAD_BASE" == https://* ]] && ! curl -fsIL "$DOWNLOAD_URL" >/dev/null 2>&1; then
    local MANIFEST_URL="${DOWNLOAD_BASE}/latest-mac.yml"
    if curl -fsSL "$MANIFEST_URL" -o "$TMP_DIR/latest-mac.yml" 2>/dev/null; then
      local ZIP_FILENAME
      ZIP_FILENAME="$(grep -E "url: .*mac-${TARGET_ARCH}\.zip" "$TMP_DIR/latest-mac.yml" | head -n 1 | sed -E 's/.*url:[[:space:]]*//; s/["'\''\r]//g; s/^[[:space:]]+//; s/[[:space:]]+$//' || true)"
      if [[ "$ZIP_FILENAME" =~ ^[A-Za-z0-9._-]+$ ]]; then
        DOWNLOAD_URL="${DOWNLOAD_BASE}/${ZIP_FILENAME}"
      fi
    fi
  fi

  echo "⬇️  Đang tải từ: ${DOWNLOAD_URL}"
  if ! curl -fL --progress-bar "$DOWNLOAD_URL" -o "$TMP_DIR/app.zip"; then
    echo "❌ Không thể tải bộ cài đặt macOS (${TARGET_ARCH}) từ máy chủ phát hành."
    echo "   Xem trực tiếp danh sách các bản cài đặt tại: https://github.com/${REPO}/releases/tag/${RELEASE_TAG}"
    exit 1
  fi

  # Xác thực mã băm toàn vẹn SHA-256 ở chế độ FAIL-CLOSED (bắt buộc thành công trước khi giải nén)
  local ASSET_BASENAME
  ASSET_BASENAME="$(basename "${DOWNLOAD_URL%%\?*}")"
  local CHECKSUMS_URL="${DOWNLOAD_BASE}/SHA256SUMS.txt"
  if ! curl -fsSL "$CHECKSUMS_URL" -o "$TMP_DIR/SHA256SUMS.txt" 2>/dev/null; then
    echo "❌ LỖI BẢO MẬT (Fail-Closed): Không thể tải bảng mã băm xác thực SHA256SUMS.txt cho ${RELEASE_TAG}!"
    echo "   Đã dừng cài đặt để bảo vệ thiết bị."
    exit 1
  fi

  local EXPECTED_SHA256
  EXPECTED_SHA256="$(awk -v target="$ASSET_BASENAME" '{ f=$2; sub(/^\*/, "", f); if ($1 ~ /^[a-fA-F0-9]{64}$/ && f == target) { print $1; exit } }' "$TMP_DIR/SHA256SUMS.txt" | tr '[:upper:]' '[:lower:]' || true)"
  if [ -z "$EXPECTED_SHA256" ]; then
    echo "❌ LỖI BẢO MẬT (Fail-Closed): Không tìm thấy mã băm SHA-256 cho '${ASSET_BASENAME}' trong SHA256SUMS.txt!"
    echo "   Đã dừng cài đặt để bảo vệ thiết bị."
    exit 1
  fi

  local ACTUAL_SHA256
  if command -v shasum >/dev/null 2>&1; then
    ACTUAL_SHA256="$(shasum -a 256 "$TMP_DIR/app.zip" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
  elif command -v sha256sum >/dev/null 2>&1; then
    ACTUAL_SHA256="$(sha256sum "$TMP_DIR/app.zip" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
  else
    echo "❌ LỖI BẢO MẬT (Fail-Closed): Không tìm thấy shasum hoặc sha256sum để xác thực gói cài đặt."
    exit 1
  fi
  if [ "$ACTUAL_SHA256" != "$EXPECTED_SHA256" ]; then
    echo "❌ LỖI BẢO MẬT: Mã băm SHA-256 không khớp với bản phát hành chính thức!"
    echo "   Kỳ vọng : ${EXPECTED_SHA256}"
    echo "   Thực tế : ${ACTUAL_SHA256}"
    echo "   Đã hủy cài đặt để bảo vệ thiết bị."
    exit 1
  fi
  echo "🔒 Đã xác thực toàn vẹn SHA-256 (${ACTUAL_SHA256:0:12}...)"

  if [ "${HDAIPRO_VERIFY_ONLY:-0}" = "1" ]; then
    exit 0
  fi

  echo "📦 Đang giải nén bằng ditto (bảo toàn macOS Frameworks & Symlinks)..."
  mkdir -p "$TMP_DIR/extracted"
  ditto -xk "$TMP_DIR/app.zip" "$TMP_DIR/extracted"

  local EXTRACTED_APP
  EXTRACTED_APP="$(find "$TMP_DIR/extracted" -maxdepth 2 -name "*.app" -type d | head -n 1)"
  if [ -z "$EXTRACTED_APP" ] || [ ! -d "$EXTRACTED_APP" ]; then
    echo "❌ Không tìm thấy tệp .app sau khi giải nén."
    exit 1
  fi

  # Đóng ứng dụng nếu đang chạy và chờ thoát hoàn toàn trước khi ghi đè
  if pgrep -x "$APP_NAME" >/dev/null 2>&1; then
    echo "🔄 Đang đóng ${APP_NAME} đang chạy để cập nhật..."
    pkill -x "$APP_NAME" >/dev/null 2>&1 || true
    local waited=0
    while pgrep -x "$APP_NAME" >/dev/null 2>&1 && [ "$waited" -lt 10 ]; do
      sleep 0.5
      waited=$((waited + 1))
    done
    if pgrep -x "$APP_NAME" >/dev/null 2>&1; then
      pkill -KILL -x "$APP_NAME" >/dev/null 2>&1 || true
      sleep 0.5
    fi
  fi

  echo "📂 Đang cài đặt vào ${TARGET_APP}..."
  if [ -w "$INSTALL_DIR" ] && { [ ! -e "$TARGET_APP" ] || [ -w "$TARGET_APP" ]; }; then
    rm -rf "$TARGET_APP"
    mv "$EXTRACTED_APP" "$TARGET_APP"
    echo "🛡️  Đang gỡ cờ cách ly Gatekeeper (com.apple.quarantine)..."
    xattr -cr "$TARGET_APP"
  else
    echo "🔐 Cần quyền quản trị viên để ghi vào ${INSTALL_DIR}..."
    sudo rm -rf "$TARGET_APP"
    sudo mv "$EXTRACTED_APP" "$TARGET_APP"
    sudo xattr -cr "$TARGET_APP"
  fi

  echo "✅ Cài đặt ${APP_NAME} hoàn tất! Đang khởi chạy ứng dụng..."
  open -a "$TARGET_APP"
}

main "$@"
