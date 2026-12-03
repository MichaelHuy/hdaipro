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

  if [ "$(uname -s)" != "Darwin" ]; then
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
  if [ "$ARCH" = "arm64" ]; then
    TARGET_ARCH="arm64"
  else
    TARGET_ARCH="x64"
  fi

  TMP_DIR="$(mktemp -d)"

  echo "🔍 Đang chuẩn bị tải ${APP_NAME} cho macOS (${TARGET_ARCH})..."

  # URL tĩnh cố định trỏ thẳng về bản phát hành mới nhất (không phụ thuộc version)
  local STATIC_ZIP_NAME="HDAIPro-Studio-mac-${TARGET_ARCH}.zip"
  local DOWNLOAD_URL="https://github.com/${REPO}/releases/latest/download/${STATIC_ZIP_NAME}"

  # Kiểm tra nhanh xem URL tĩnh có sẵn hay không; fallback sang latest-mac.yml nếu cần
  if ! curl -fsIL "$DOWNLOAD_URL" >/dev/null 2>&1; then
    local MANIFEST_URL="https://github.com/${REPO}/releases/latest/download/latest-mac.yml"
    if curl -fsSL "$MANIFEST_URL" -o "$TMP_DIR/latest-mac.yml" 2>/dev/null; then
      local ZIP_FILENAME
      ZIP_FILENAME="$(grep -E "url: .*mac-${TARGET_ARCH}\.zip" "$TMP_DIR/latest-mac.yml" | head -n 1 | sed -E 's/.*url:[[:space:]]*//; s/["'\''\r]//g; s/^[[:space:]]+//; s/[[:space:]]+$//' || true)"
      if [[ "$ZIP_FILENAME" =~ ^[A-Za-z0-9._-]+$ ]]; then
        DOWNLOAD_URL="https://github.com/${REPO}/releases/latest/download/${ZIP_FILENAME}"
      fi
    fi
  fi

  echo "⬇️  Đang tải từ: ${DOWNLOAD_URL}"
  if ! curl -fL --progress-bar "$DOWNLOAD_URL" -o "$TMP_DIR/app.zip"; then
    if [ "$TARGET_ARCH" = "x64" ]; then
      echo "❌ Bản cài đặt macOS chip Intel (x64) hiện đang tạm ngưng phát hành trong phiên bản này (hiện hỗ trợ Mac Apple Silicon từ M1 trở lên & Windows 10/11)."
      echo "   Xem chi tiết các bản cài đặt tại: https://github.com/${REPO}/releases/latest"
    fi
    exit 1
  fi

  # Xác thực mã băm toàn vẹn SHA-256 (nếu bản phát hành có tệp SHA256SUMS.txt)
  local ASSET_BASENAME
  ASSET_BASENAME="$(basename "${DOWNLOAD_URL%%\?*}")"
  local CHECKSUMS_URL="https://github.com/${REPO}/releases/latest/download/SHA256SUMS.txt"
  if curl -fsSL "$CHECKSUMS_URL" -o "$TMP_DIR/SHA256SUMS.txt" 2>/dev/null; then
    local EXPECTED_SHA256
    EXPECTED_SHA256="$(awk -v target="$ASSET_BASENAME" '{ f=$2; sub(/^\*/, "", f); if ($1 ~ /^[a-fA-F0-9]{64}$/ && f == target) { print $1; exit } }' "$TMP_DIR/SHA256SUMS.txt" | tr '[:upper:]' '[:lower:]' || true)"
    if [ -n "$EXPECTED_SHA256" ]; then
      local ACTUAL_SHA256
      ACTUAL_SHA256="$(shasum -a 256 "$TMP_DIR/app.zip" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
      if [ "$ACTUAL_SHA256" != "$EXPECTED_SHA256" ]; then
        echo "❌ LỖI BẢO MẬT: Mã băm SHA-256 không khớp với bản phát hành chính thức!"
        echo "   Kỳ vọng : ${EXPECTED_SHA256}"
        echo "   Thực tế : ${ACTUAL_SHA256}"
        echo "   Đã hủy cài đặt để bảo vệ thiết bị."
        exit 1
      fi
      echo "🔒 Đã xác thực toàn vẹn SHA-256 (${ACTUAL_SHA256:0:12}...)"
    fi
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
