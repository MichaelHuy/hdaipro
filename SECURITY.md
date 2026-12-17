# 🛡️ Chính Sách Bảo Mật & Xác Thực Bộ Cài Đặt (Security Policy)

**Vi Tính Hoàng Đức** cam kết đảm bảo tính toàn vẹn và an toàn cho mọi gói cài đặt **HDAIPro Studio** được phát hành tới khách hàng.

---

## 1. Nguồn Tải Chính Thức Duy Nhất

Khách hàng chỉ nên tải bộ cài đặt **HDAIPro Studio** từ 3 địa chỉ phân phối chính thức sau:
1. Trang tải trên Website chủ quản: **`https://vitinhhoangduc.com/download`**
2. Mạng phân phối tốc độ cao Cloudflare R2 Edge CDN: **`https://releases.vitinhhoangduc.com`**
3. Cổng phát hành dự phòng chính thức trên GitHub: **`https://github.com/MichaelHuy/hdaipro/releases`**

Tuyệt đối không tải bộ cài từ các trang chia sẻ phần mềm không rõ nguồn gốc để tránh nguy cơ bị gắn kèm phần mềm độc hại.

---

## 2. Hướng Dẫn Kiểm Tra Mã Băm Toàn Vẹn (`SHA-256`)

Mỗi phiên bản phát hành đều đi kèm tệp **`SHA256SUMS.txt`** chứa mã băm mật mã học của từng gói cài đặt. Bạn có thể tự kiểm tra trước khi mở bộ cài:

### Trên macOS (Apple Silicon M1+ & Intel x64 — `.dmg` & `.zip`)
Mở **Terminal** tại thư mục chứa tệp vừa tải về và chạy:
```bash
shasum -a 256 ~/Downloads/HDAIPro-Studio-mac-arm64.dmg
# Hoặc đối với bản Mac chip Intel:
shasum -a 256 ~/Downloads/HDAIPro-Studio-mac-x64.dmg
# Đối với gói nén dùng cho cập nhật tự động & trình cài 1 dòng install.sh:
shasum -a 256 ~/Downloads/HDAIPro-Studio-mac-arm64.zip
shasum -a 256 ~/Downloads/HDAIPro-Studio-mac-x64.zip
```

### Trên Windows 10 / 11 (PowerShell)
```powershell
Get-FileHash "$HOME\Downloads\HDAIPro-Studio-win-x64.exe" -Algorithm SHA256
# Hoặc dùng lệnh truyền thống trên Command Prompt:
CertUtil -hashfile "$HOME\Downloads\HDAIPro-Studio-win-x64.exe" SHA256
```

### Trên Linux (Ubuntu / Debian `.deb` & `.AppImage`)
```bash
sha256sum ~/Downloads/HDAIPro-Studio-linux-x64.deb
sha256sum ~/Downloads/HDAIPro-Studio-linux-x64.AppImage
```

Đối chiếu chuỗi 64 ký tự hiện ra với dòng tương ứng trong tệp [**Link 1 · `SHA256SUMS.txt` (CDN Tốc Độ Cao)**](https://releases.vitinhhoangduc.com/desktop/channels/stable/SHA256SUMS.txt) hoặc [Link 2 · `SHA256SUMS.txt` (GitHub Mirror)](https://github.com/MichaelHuy/hdaipro/releases/latest/download/SHA256SUMS.txt). Nếu trùng khớp 100%, tệp cài đặt của bạn hoàn toàn nguyên bản từ hệ thống đóng gói tự động của Vi Tính Hoàng Đức.

---

## 3. Cơ Chế Bảo Vệ Tự Động Cập Nhật & Cài Đặt 1 Dòng (`install.sh` Fail-Closed)
- Trình cài đặt nhanh `install.sh` trên macOS luôn tải kèm bảng mã băm chính thức `SHA256SUMS.txt` và đối chiếu **Fail-Closed** mã băm **`SHA-256`** của gói `HDAIPro-Studio-mac-arm64.zip` / `HDAIPro-Studio-mac-x64.zip` trước khi giải nén vào `/Applications/HDAIPro Studio.app` (tự động hủy ngay nếu thiếu hoặc sai lệch mã băm).
- Mọi gói cập nhật tự động tải ngầm qua ứng dụng trên Windows (`latest.yml`), macOS (`latest-mac.yml`) và Linux (`latest-linux.yml`) đều được kiểm chứng chữ ký băm **`SHA-512`** đối chiếu với manifest phát hành trước khi cài đặt. Nếu tệp tải về bị lỗi đường truyền hoặc sai lệch dù chỉ 1 bit, ứng dụng sẽ lập tức hủy bỏ và xóa tệp tạm.
- Gói ứng dụng được bảo vệ bằng cơ chế **Electron Fuses** (vô hiệu hóa `ELECTRON_RUN_AS_NODE`, khóa cổng gỡ lỗi CLI, mã hóa lưu trữ phiên đăng nhập bằng keychain phần cứng của hệ điều hành và chỉ nạp gói `.asar` nguyên vẹn).

---

## 4. Báo Cáo Vấn Đề Bảo Mật
Nếu bạn phát hiện bất kỳ dấu hiệu giả mạo bộ cài hoặc lỗ hổng bảo mật nào liên quan đến HDAIPro Studio, vui lòng thông báo trực tiếp và bảo mật tới đội ngũ kỹ thuật của chúng tôi:
- **Email:** `admin@vitinhhoangduc.com` (Tiêu đề: `[SECURITY] HDAIPro Studio`)
- **Hotline hỗ trợ:** `0833 535 385`
