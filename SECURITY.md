# 🛡️ Chính Sách Bảo Mật & Xác Thực Bộ Cài Đặt (Security Policy)

**Vi Tính Hoàng Đức** cam kết đảm bảo tính toàn vẹn và an toàn cho mọi gói cài đặt **HDAIPro Studio** được phát hành tới khách hàng.

---

## 1. Nguồn Tải Chính Thức Duy Nhất

Khách hàng chỉ nên tải bộ cài đặt **HDAIPro Studio** từ 2 địa chỉ chính thức sau:
1. Trang tải trên Website chủ quản: **`https://vitinhhoangduc.com/download`**
2. Cổng phát hành chính thức trên GitHub: **`https://github.com/MichaelHuy/hdaipro/releases`**

Tuyệt đối không tải bộ cài từ các trang chia sẻ phần mềm không rõ nguồn gốc để tránh nguy cơ bị gắn kèm phần mềm độc hại.

---

## 2. Hướng Dẫn Kiểm Tra Mã Băm Toàn Vẹn (`SHA-256`)

Mỗi phiên bản phát hành đều đi kèm tệp **`SHA256SUMS.txt`** chứa mã băm mật mã học của từng gói cài đặt. Bạn có thể tự kiểm tra trước khi mở bộ cài:

### Trên macOS (Apple Silicon M1+ & Intel x64)
Mở **Terminal** tại thư mục chứa tệp vừa tải về và chạy:
```bash
shasum -a 256 ~/Downloads/HDAIPro-Studio-mac-arm64.dmg
# Hoặc đối với bản Mac chip Intel:
shasum -a 256 ~/Downloads/HDAIPro-Studio-mac-x64.dmg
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

Đối chiếu chuỗi 64 ký tự hiện ra với dòng tương ứng trong tệp [`SHA256SUMS.txt`](https://github.com/MichaelHuy/hdaipro/releases/latest/download/SHA256SUMS.txt). Nếu trùng khớp 100%, tệp cài đặt của bạn hoàn toàn nguyên bản từ hệ thống đóng gói tự động của Vi Tính Hoàng Đức.

---

## 3. Cơ Chế Bảo Vệ Tự Động Cập Nhật
- Mọi gói cập nhật tự động tải ngầm qua ứng dụng đều được kiểm chứng chữ ký băm **`SHA-512`** đối chiếu với manifest phát hành trước khi giải nén và cài đặt. Nếu tệp tải về bị lỗi đường truyền hoặc sai lệch dù chỉ 1 bit, ứng dụng sẽ lập tức hủy bỏ và xóa tệp tạm.
- Gói ứng dụng được bảo vệ bằng cơ chế **Electron Fuses** (vô hiệu hóa `ELECTRON_RUN_AS_NODE`, khóa cổng gỡ lỗi CLI, mã hóa lưu trữ phiên đăng nhập bằng keychain phần cứng của hệ điều hành và chỉ nạp gói `.asar` nguyên vẹn).

---

## 4. Báo Cáo Vấn Đề Bảo Mật
Nếu bạn phát hiện bất kỳ dấu hiệu giả mạo bộ cài hoặc lỗ hổng bảo mật nào liên quan đến HDAIPro Studio, vui lòng thông báo trực tiếp và bảo mật tới đội ngũ kỹ thuật của chúng tôi:
- **Email:** `admin@vitinhhoangduc.com` (Tiêu đề: `[SECURITY] HDAIPro Studio`)
- **Hotline hỗ trợ:** `0833 535 385`
