#!/usr/bin/env bash
set -euo pipefail

# Bundled offline fallback; release-version.js keeps this aligned with package.json.
DEFAULT_RELEASE_TAG="v1.0.5"

TMP_DIR=""
cleanup_tmp_dir() {
  if [ -n "${TMP_DIR:-}" ] && [ -d "$TMP_DIR" ]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup_tmp_dir EXIT

github_release_base() {
  printf 'https://github.com/MichaelHuy/hdaipro/releases/download/%s' "$1"
}

read_content_length() {
  awk 'tolower($1) == "content-length:" { value=$2 } END { gsub("\\r", "", value); print value }'
}

remote_content_length() {
  curl -fsSLI --connect-timeout 5 --max-time 15 "$1" 2>/dev/null | read_content_length || true
}

probe_download_speed() {
  local url="$1"
  local output_file="$2"
  curl -fLsS -L --range 0-1048575 --connect-timeout 1 --max-time 2 \
    -o /dev/null -w '%{speed_download}' "$url" 2>/dev/null > "$output_file" || true
  local measured_speed
  measured_speed="$(awk 'NF && $1 ~ /^[0-9]+([.][0-9]+)?$/ { print $1; exit }' "$output_file")"
  printf '%s\n' "$measured_speed" > "$output_file"
}

select_fastest_release_base() {
  local tag="$1"
  local asset="$2"
  local github_base r2_base r2_speed_file github_speed_file r2_speed github_speed
  github_base="$(github_release_base "$tag")"
  r2_base="${HDAIPRO_RELEASE_DOWNLOAD_BASE:-}"
  r2_base="${r2_base%/}"
  if [ -z "$r2_base" ]; then
    r2_base="https://releases.vitinhhoangduc.com/desktop/releases/${tag}"
  elif [[ "$r2_base" == https://github.com/* ]]; then
    github_base="$r2_base"
    r2_base="https://releases.vitinhhoangduc.com/desktop/releases/${tag}"
  fi

  if [[ "$r2_base" != http://* && "$r2_base" != https://* ]]; then
    printf '%s\n' "$r2_base"
    return 0
  fi

  r2_speed_file="$TMP_DIR/r2-speed.txt"
  github_speed_file="$TMP_DIR/github-speed.txt"
  probe_download_speed "${r2_base}/${asset}" "$r2_speed_file" &
  local r2_pid=$!
  probe_download_speed "${github_base}/${asset}" "$github_speed_file" &
  local github_pid=$!
  wait "$r2_pid" || true
  r2_speed="$(cat "$r2_speed_file" 2>/dev/null || true)"

  # R2 đã đạt trên 2 MB/s thì dùng ngay, không để một probe GitHub chậm giữ installer lại.
  if awk -v r2="$r2_speed" 'BEGIN { exit !(r2 >= 2000000) }'; then
    kill "$github_pid" 2>/dev/null || true
    wait "$github_pid" 2>/dev/null || true
    printf '%s\n' "$r2_base"
    return 0
  fi

  wait "$github_pid" || true
  github_speed="$(cat "$github_speed_file" 2>/dev/null || true)"

  if awk -v r2="$r2_speed" -v github="$github_speed" 'BEGIN { exit !(r2 > 0 && r2 >= github) }'; then
    printf '%s\n' "$r2_base"
  else
    printf '%s\n' "$github_base"
  fi
}

download_one_range() {
  local url="$1"
  local start="$2"
  local end="$3"
  local part_file="$4"
  local attempt_file="${part_file}.attempt"
  local header_file="${part_file}.headers"
  local expected_bytes=$((end - start + 1))
  local attempts=0 received offset status content_range

  while [ "$attempts" -lt 7 ]; do
    received=0
    if [ -f "$part_file" ]; then
      received="$(wc -c < "$part_file" | tr -d '[:space:]')"
    fi
    [ "$received" -ge "$expected_bytes" ] && return 0
    offset=$((start + received))
    : > "$attempt_file"
    : > "$header_file"
    status="$(curl -sSL --range "${offset}-${end}" --connect-timeout 8 --max-time 180 \
      -D "$header_file" -o "$attempt_file" -w '%{http_code}' "$url" 2>/dev/null || true)"
    content_range="$(awk 'tolower($1) == "content-range:" { value=$0 } END { sub(/^[^:]*:[[:space:]]*/, "", value); gsub("\\r", "", value); print value }' "$header_file")"
    if [[ "$status" != "206" ]] || [[ "$content_range" != "bytes ${offset}-"* ]]; then
      rm -f "$attempt_file" "$header_file"
      return 1
    fi

    local attempt_bytes
    attempt_bytes="$(wc -c < "$attempt_file" | tr -d '[:space:]')"
    if [ "$attempt_bytes" -gt 0 ]; then
      cat "$attempt_file" >> "$part_file"
    fi
    rm -f "$attempt_file" "$header_file"
    attempts=$((attempts + 1))
  done

  received=0
  [ ! -f "$part_file" ] || received="$(wc -c < "$part_file" | tr -d '[:space:]')"
  [ "$received" -eq "$expected_bytes" ]
}

download_parallel_ranges() {
  local url="$1"
  local output_file="$2"
  local expected_size="$3"
  local chunks=8
  local chunk_size start end index
  local pids=()
  local range_ok=1
  local part_file

  if ! [[ "$expected_size" =~ ^[0-9]+$ ]] || [ "$expected_size" -lt 8 ]; then
    : > "$output_file"
    curl -fL --retry 6 --retry-all-errors -C - --progress-bar "$url" -o "$output_file"
    return
  fi

  chunk_size=$(((expected_size + chunks - 1) / chunks))
  rm -f "$output_file" "${output_file}.part."*
  for ((index = 0; index < chunks; index++)); do
    start=$((index * chunk_size))
    [ "$start" -lt "$expected_size" ] || break
    end=$((start + chunk_size - 1))
    [ "$end" -lt "$expected_size" ] || end=$((expected_size - 1))
    part_file="${output_file}.part.${index}"
    download_one_range "$url" "$start" "$end" "$part_file" &
    pids+=("$!")
  done

  for index in "${!pids[@]}"; do
    if ! wait "${pids[$index]}"; then
      range_ok=0
    fi
  done

  if [ "$range_ok" = "1" ]; then
    : > "$output_file"
    for ((index = 0; index < chunks; index++)); do
      part_file="${output_file}.part.${index}"
      [ -f "$part_file" ] || break
      cat "$part_file" >> "$output_file"
    done
    local actual_size
    actual_size="$(wc -c < "$output_file" | tr -d '[:space:]')"
    if [ "$actual_size" = "$expected_size" ]; then
      rm -f "${output_file}.part."*
      return 0
    fi
  fi

  echo "⚠️  Máy chủ không hỗ trợ đủ 8 luồng Range; tiếp tục tải có nối lại." >&2
  rm -f "$output_file"
  : > "$output_file"
  curl -fL --retry 6 --retry-all-errors -C - --progress-bar "$url" -o "$output_file"
  rm -f "${output_file}.part."*
}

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
  local CUSTOM_BASE="${HDAIPRO_RELEASE_DOWNLOAD_BASE:-}"
  CUSTOM_BASE="${CUSTOM_BASE%/}"
  local RELEASE_TAG="${HDAIPRO_VERSION:-}"
  RELEASE_TAG="${RELEASE_TAG#v}"
  if [ -z "$RELEASE_TAG" ] && [[ "$CUSTOM_BASE" =~ /releases/(v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z._-]+)?)$ ]]; then
    RELEASE_TAG="${BASH_REMATCH[1]#v}"
  fi
  if [ -z "$RELEASE_TAG" ]; then
    local R2_POLICY_VERSION=""
    local POLICY_JSON=""
    POLICY_JSON="$(curl -fsSL --connect-timeout 1 --max-time 2 \
      https://releases.vitinhhoangduc.com/desktop/channels/stable/release-policy.json 2>/dev/null || true)"
    R2_POLICY_VERSION="$(printf '%s' "$POLICY_JSON" | sed -nE 's/.*"(latestVersion|version)"[[:space:]]*:[[:space:]]*"(v?[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z._-]+)?)".*/\2/p' | head -n 1)"
    R2_POLICY_VERSION="${R2_POLICY_VERSION#v}"
    if [ -n "$R2_POLICY_VERSION" ]; then
      RELEASE_TAG="$R2_POLICY_VERSION"
    else
      local EFFECTIVE_LATEST_URL=""
      EFFECTIVE_LATEST_URL="$(curl -fsSLI --connect-timeout 2 --max-time 4 -o /dev/null -w '%{url_effective}' "https://github.com/${REPO}/releases/latest" 2>/dev/null || true)"
      if [[ "$EFFECTIVE_LATEST_URL" =~ /releases/tag/(v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z._-]+)?)$ ]]; then
        RELEASE_TAG="${BASH_REMATCH[1]#v}"
      else
        RELEASE_TAG="${DEFAULT_RELEASE_TAG#v}"
        echo "⚠️ Không đọc được version mới nhất từ GitHub hoặc R2; dùng tag đã đóng gói ${DEFAULT_RELEASE_TAG}."
      fi
    fi
  fi
  RELEASE_TAG="v${RELEASE_TAG#v}"

  local GITHUB_BASE
  GITHUB_BASE="$(github_release_base "$RELEASE_TAG")"
  echo "🔍 Đang chuẩn bị tải ${APP_NAME} ${RELEASE_TAG} cho macOS (${TARGET_ARCH})..."

  local STATIC_ZIP_NAME="HDAIPro-Studio-mac-${TARGET_ARCH}.zip"
  local DOWNLOAD_BASE
  DOWNLOAD_BASE="$(select_fastest_release_base "$RELEASE_TAG" "$STATIC_ZIP_NAME")"
  local DOWNLOAD_URL="${DOWNLOAD_BASE}/${STATIC_ZIP_NAME}"

  if [[ "$DOWNLOAD_BASE" == https://* ]] && ! curl -fsIL --connect-timeout 2 --max-time 4 "$DOWNLOAD_URL" >/dev/null 2>&1; then
    local MANIFEST_URL="${DOWNLOAD_BASE}/latest-mac.yml"
    if curl -fsSL "$MANIFEST_URL" -o "$TMP_DIR/latest-mac.yml" 2>/dev/null; then
      local ZIP_FILENAME
      ZIP_FILENAME="$(grep -E "url: .*mac-${TARGET_ARCH}\.zip" "$TMP_DIR/latest-mac.yml" | head -n 1 | sed -E 's/.*url:[[:space:]]*//; s/["'\''\r]//g; s/^[[:space:]]+//; s/[[:space:]]+$//' || true)"
      if [[ "$ZIP_FILENAME" =~ ^[A-Za-z0-9._-]+$ ]]; then
        DOWNLOAD_URL="${DOWNLOAD_BASE}/${ZIP_FILENAME}"
      fi
    fi
  fi

  local EXPECTED_SIZE
  EXPECTED_SIZE="$(remote_content_length "$DOWNLOAD_URL")"
  echo "⬇️  Đang tải từ: ${DOWNLOAD_URL}"
  if ! download_parallel_ranges "$DOWNLOAD_URL" "$TMP_DIR/app.zip" "$EXPECTED_SIZE"; then
    echo "❌ Không thể tải bộ cài đặt macOS (${TARGET_ARCH}) từ máy chủ phát hành."
    echo "   Xem trực tiếp danh sách các bản cài đặt tại: https://github.com/${REPO}/releases/tag/${RELEASE_TAG}"
    exit 1
  fi

  # Xác thực mã băm toàn vẹn SHA-256 ở chế độ FAIL-CLOSED (bắt buộc thành công trước khi giải nén)
  local ASSET_BASENAME
  ASSET_BASENAME="$(basename "${DOWNLOAD_URL%%\?*}")"
  local CHECKSUMS_URL=""
  if [ -n "$CUSTOM_BASE" ] && [[ "$CUSTOM_BASE" != https://releases.vitinhhoangduc.com/* ]] && [[ "$CUSTOM_BASE" != https://github.com/* ]]; then
    CHECKSUMS_URL="${CUSTOM_BASE}/SHA256SUMS.txt"
    if ! curl -fsSL "$CHECKSUMS_URL" -o "$TMP_DIR/SHA256SUMS.txt" 2>/dev/null; then
      echo "❌ LỖI BẢO MẬT (Fail-Closed): Không thể tải bảng mã băm xác thực SHA256SUMS.txt từ nguồn tùy chỉnh ${CUSTOM_BASE}!"
      echo "   Đã dừng cài đặt để bảo vệ thiết bị."
      exit 1
    fi
  else
    local R2_RELEASE_BASE="$CUSTOM_BASE"
    if [ -z "$R2_RELEASE_BASE" ] || [[ "$R2_RELEASE_BASE" == https://github.com/* ]]; then
      R2_RELEASE_BASE="https://releases.vitinhhoangduc.com/desktop/releases/${RELEASE_TAG}"
    fi
    CHECKSUMS_URL="${R2_RELEASE_BASE}/SHA256SUMS.txt"
    if ! curl -fsSL "$CHECKSUMS_URL" -o "$TMP_DIR/SHA256SUMS.txt" 2>/dev/null; then
      local FALLBACK_GITHUB_BASE="$GITHUB_BASE"
      if [[ "$CUSTOM_BASE" == https://github.com/* ]]; then
        FALLBACK_GITHUB_BASE="$CUSTOM_BASE"
      fi
      CHECKSUMS_URL="${FALLBACK_GITHUB_BASE}/SHA256SUMS.txt"
      if ! curl -fsSL "$CHECKSUMS_URL" -o "$TMP_DIR/SHA256SUMS.txt" 2>/dev/null; then
        echo "❌ LỖI BẢO MẬT (Fail-Closed): Không thể tải bảng mã băm xác thực SHA256SUMS.txt từ R2 hoặc GitHub cho ${RELEASE_TAG}!"
        echo "   Đã dừng cài đặt để bảo vệ thiết bị."
        exit 1
      fi
    fi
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
