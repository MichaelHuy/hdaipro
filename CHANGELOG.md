# 📋 Nhật Ký Phiên Bản (Changelog) — HDAIPro Studio

Tài liệu này ghi nhận các tính năng mới, cải tiến hiệu năng và bản vá lỗi chính thức dành cho khách hàng sử dụng **HDAIPro Studio Desktop**.

> Tải phiên bản mới nhất tại: [vitinhhoangduc.com/download](https://vitinhhoangduc.com/download) hoặc mục [GitHub Releases](https://github.com/MichaelHuy/hdaipro/releases/latest).

---

## [v0.1.1] — 2026-12-02

### ✨ Điểm Mới Nổi Bật Trong Phiên Bản v0.1.1

- **Tương thích toàn diện Windows 10 / 11 (64-bit), Màn hình Laptop 150% DPI & macOS Apple Silicon (M1+):** Tối ưu bộ cài chuẩn Windows, căn chỉnh hiển thị sắc nét trên màn hình DPI cao, tăng tốc phần cứng đồ họa, vận hành êm ái không hiện cửa sổ dòng lệnh phụ và hỗ trợ trọn vẹn các thế hệ Mac Apple Silicon từ M1 trở lên.
- **Bác Sĩ Hệ Thống 3 Tầng & Trợ Lý Cài Đặt 1-Chạm:** Tự động kiểm tra toàn diện môi trường máy tính (FFmpeg, phông chữ, VC++ x64, Python 3.12 kể cả ngoài PATH, trình duyệt đồng hành, VieNeu và Whisper) kèm nút cài đặt phụ trợ có hướng dẫn ngay trong Cài Đặt.
- **Phòng Thu Giọng Đọc AI, Hậu Kỳ 4-Stem & Hòa Âm Phim Tài Liệu Sử Thi 4 Lớp:** Nâng cấp chuẩn hóa phát âm Anh–Việt tự nhiên, từ điển phát âm theo từng kênh, ghép âm thanh 1-pass chống lách tách, bàn trộn 4 lớp (Giọng kể, Nhạc giao hưởng, Không gian nền, Tiếng động theo kỷ nguyên), chọn đoạn thu tốt nhất, soát lỗi đọc ngược và kiểm định chất lượng xuất bản chuẩn phát sóng -14 LUFS.
- **Tạo Video Từ Audio (Whisper Offline 1-Chạm), Xưởng Phim Điện Ảnh & Tutorial Studio:** Chuyển đổi tệp thu âm dài đến 60 phút thành phụ đề và khung cảnh video ngoại tuyến, nhận diện trực tiếp bản hòa âm 4 lớp, bổ sung kiểm tra môi trường thông minh trên macOS mới, quy trình đạo diễn phân cảnh tự động, 4 phong cách khung hình hướng dẫn kèm hiệu ứng con trỏ mượt mà và công cụ lên lịch đa kênh.
- **Báo Lỗi 1-Chạm (Flight Recorder), Bảo Mật Cục Bộ & Cập Nhật Tự Động Thông Minh:** Tích hợp hộp đen ghi nhận trạng thái giúp gửi báo lỗi nhanh chóng chỉ với 1 chạm, khóa dịch vụ giọng đọc cục bộ chỉ lắng nghe an toàn trên máy cục bộ (localhost), tối ưu bảo vệ gói đóng gói ứng dụng và nâng cấp mượt mà từ kênh phát hành chính thức.

## [v0.1.0] — 2026-11-27

### ✨ Tính năng nổi bật
- **Ra mắt phiên bản đầu tiên HDAIPro Studio Desktop (`v0.1.0`)** trên 3 kiến trúc chính: macOS (Apple Silicon M1–M4), macOS (Intel x64) và Windows 10/11 (64-bit).
- **AI Video Studio & NoVoice Viral Studio:** Hệ thống biên tập kịch bản, dựng Storyboard trực quan, xem trước thời gian thực (Live Preview) và kết xuất video chuẩn mạng xã hội (`9:16` / `16:9`) tốc độ cao.
- **Audio Maker & Trình Cài Đặt VieNeu Offline Dễ Dùng:** Tổng hợp giọng đọc AI tiếng Việt & đa ngôn ngữ 48kHz ngay trên máy tính cá nhân, tích hợp trình hướng dẫn cài đặt trực quan từng bước cho người không rành công nghệ.
- **Veo 3 & Xưởng Phim Điện Ảnh:** Không gian sản xuất video điện ảnh nhiều phân cảnh giữ đồng nhất nhân vật, hòa âm đa lớp và kết xuất phim liền mạch.
- **Smart Auto-Update Đa Nền Tảng:** Tự động nhận biết phiên bản mới, tải ngầm gói cập nhật khi máy không bận xuất video và nâng cấp nhanh chỉ với 1 cú nhấp chuột.

### 🛡️ Bảo mật & Độ ổn định
- Tích hợp khóa bảo vệ toàn vẹn gói ứng dụng (Electron Fuses & ASAR Integrity) và công bố mã băm mật mã `SHA-256` công khai cho mọi bộ cài đặt.
- Tối ưu đóng gói sẵn gói giao diện kết xuất video và quản lý bộ nhớ an toàn trên kho lưu trữ cục bộ của người dùng.
