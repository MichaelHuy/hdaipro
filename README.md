# 🚀 HDAIPro Studio — AI Video Maker & Audio Studio

**Phiên bản mới nhất:** `v0.1.0` • **Ngày phát hành:** `2026-11-28`  
**Trang chủ chính thức:** [vitinhhoangduc.com/download](https://vitinhhoangduc.com/download) • **Bảng giá & Gói dịch vụ:** [vitinhhoangduc.com/pricing](https://vitinhhoangduc.com/pricing)

> **Lưu ý Bản quyền Thương mại:** Kho lưu trữ này là **Cổng Phân Phối Bộ Cài Đặt & Thông Báo Phiên Bản Chính Thức** của phần mềm thương mại **HDAIPro Studio** do **Vi Tính Hoàng Đức** phát triển và sở hữu bản quyền. Kho này chỉ cung cấp gói cài đặt nhị phân đã đóng gói bảo mật, mã băm xác thực toàn vẹn `SHA-256` và tài liệu hướng dẫn cho khách hàng — không công khai mã nguồn sản phẩm.

---

## 📥 Tải Xuống Phiên Bản Chính Thức (`v0.1.0`)

Bạn có thể tải trực tiếp gói cài đặt phù hợp với máy tính của mình từ bảng dưới đây hoặc sử dụng [Trang Tải Tự Động Nhận Diện Hệ Điều Hành](https://vitinhhoangduc.com/download):

| Hệ Điều Hành / Kiến Trúc | Gói Cài Đặt Trực Tiếp | Ghi Chú Khuyên Dùng |
| :--- | :--- | :--- |
| 🍏 **macOS (Apple Silicon M1 / M2 / M3 / M4)** | [**Tải HDAIPro-Studio-mac-arm64.dmg**](https://github.com/MichaelHuy/hdaipro/releases/latest/download/HDAIPro-Studio-mac-arm64.dmg) | Tối ưu phần cứng GPU Metal tốc độ cao |
<!-- Khi mở lại Mac Intel trên GitHub Actions, bỏ comment dòng dưới:
| 💻 **macOS (Chip Intel Core i5 / i7 / i9)** | [**Tải HDAIPro-Studio-mac-x64.dmg**](https://github.com/MichaelHuy/hdaipro/releases/latest/download/HDAIPro-Studio-mac-x64.dmg) | Dành cho các dòng Mac chip Intel 64-bit |
-->
| 🪟 **Windows 10 / 11 (64-bit Installer)** | [**Tải HDAIPro-Studio-win-x64.exe**](https://github.com/MichaelHuy/hdaipro/releases/latest/download/HDAIPro-Studio-win-x64.exe) | Trình cài đặt chuẩn NSIS hỗ trợ cập nhật tự động |
| 📦 **Windows 10 / 11 (Bản nén ZIP)** | [Tải HDAIPro-Studio-win-x64.zip](https://github.com/MichaelHuy/hdaipro/releases/latest/download/HDAIPro-Studio-win-x64.zip) | Dành cho máy hạn chế quyền cài đặt |

> ℹ️ *Phiên bản macOS Intel (`x64`) và Linux Desktop tạm ngưng phát hành trong giai đoạn hiện tại để tập trung tối ưu trải nghiệm cho macOS Apple Silicon (`M1–M4`) và Windows 10/11.*

🔗 **Xem toàn bộ lịch sử phiên bản & mã băm xác thực:** [Danh sách Releases](https://github.com/MichaelHuy/hdaipro/releases) • [CHANGELOG.md](./CHANGELOG.md) • [SHA256SUMS.txt](https://github.com/MichaelHuy/hdaipro/releases/latest/download/SHA256SUMS.txt)

---

## ⚡ Cài Đặt & Cập Nhật Nhanh 1 Dòng Lệnh Trên macOS

Trên macOS 13 / 14 / 15+, để cài đặt mới hoặc nâng cấp nhanh lên phiên bản mới nhất và **tự động gỡ cảnh báo Gatekeeper**, mở ứng dụng **Terminal** và dán lệnh sau:

```bash
curl -fsSL https://raw.githubusercontent.com/MichaelHuy/hdaipro/main/install.sh | bash
```

Trình cài đặt sẽ tự động nhận diện chip Apple Silicon (`arm64`) hoặc Intel (`x64`), đối chiếu mã băm an toàn `SHA-256`, cài đặt vào `/Applications/HDAIPro Studio.app` và khởi chạy ứng dụng.

---

## ✨ Điểm Nổi Bật Của HDAIPro Studio

1. **AI Video Studio & NoVoice Viral Studio:** Biên tập kịch bản đa chiều, tự động dàn cảnh Storyboard, đồng bộ phụ đề chữ động và xuất video dọc `9:16` sắc nét chuẩn TikTok, Reels, YouTube Shorts ngay trên phần cứng máy trạm cá nhân.
2. **Audio Maker & Giọng Đọc AI Tự Nhiên (48kHz):** Tích hợp hệ sinh thái tổng hợp giọng đọc tiếng Việt & đa ngôn ngữ chất lượng phòng thu, hỗ trợ sản xuất sách nói và thuyết minh thời lượng dài.
3. **Veo 3 Cinema Studio:** Quy trình tiền kỳ kịch bản điện ảnh, đồng nhất nhân vật và ghép nối phim tự động.
4. **Tự Động Cập Nhật Thông Minh (Smart Auto-Update):** Tự động kiểm tra và tải ngầm bản nâng cấp mới khi máy rảnh, không làm gián đoạn quá trình xuất video của bạn.

---

## 🛠️ Hướng Dẫn Mở Ứng Dụng Lần Đầu

### Trên Windows 10 / 11 (SmartScreen)
Nếu Windows hiển thị hộp thoại màu xanh *"Windows protected your PC"*:
1. Nhấn vào dòng chữ **More info** (Thông tin thêm).
2. Nhấn nút **Run anyway** (Vẫn chạy) để bắt đầu cài đặt.

### Trên macOS (Nếu cài thủ công qua tệp `.dmg`)
Sau khi kéo **HDAIPro Studio** vào thư mục `Applications`, nếu macOS báo không thể mở do ứng dụng tải từ Internet, hãy chạy lệnh sau trong **Terminal**:
```bash
xattr -cr "/Applications/HDAIPro Studio.app"
```

---

## 💻 Cấu Hình Hệ Thống Khuyến Nghị

| Thành Phần | Cấu Hình Tối Thiểu | Cấu Hình Khuyến Nghị |
| :--- | :--- | :--- |
| **Hệ điều hành** | macOS 13+, Windows 10 64-bit | macOS 14/15+ (Apple Silicon), Windows 11 64-bit |
| **Vi xử lý (CPU)** | Apple M1 / Intel Core i5 (4 nhân) | Apple M2/M3/M4 / Intel Core i7 hoặc AMD Ryzen 7 |
| **Bộ nhớ RAM** | 8 GB | 16 GB trở lên |
| **Ổ cứng trống** | 5 GB SSD | 20 GB NVMe SSD trở lên |

---

## 📞 Hỗ Trợ Khách Hàng & Bản Quyền

* **Đơn vị phát triển:** Vi Tính Hoàng Đức
* **Địa chỉ:** 459 Phạm Văn Đồng, Phường 13, Quận Bình Thạnh, TP. Hồ Chí Minh
* **Hotline / Zalo hỗ trợ:** `0833 535 385`
* **Email:** `admin@vitinhhoangduc.com`
* **Website:** [https://vitinhhoangduc.com](https://vitinhhoangduc.com)
* **Giấy phép sử dụng:** Phần mềm thương mại độc quyền — xem chi tiết tại [LICENSE.md](./LICENSE.md) và chính sách xác thực an toàn tại [SECURITY.md](./SECURITY.md).
