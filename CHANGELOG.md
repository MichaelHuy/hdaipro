# 📋 Nhật Ký Phiên Bản (Changelog) — HDAIPro Studio

Tài liệu này ghi nhận các tính năng mới, cải tiến hiệu năng và bản vá lỗi chính thức dành cho khách hàng sử dụng **HDAIPro Studio Desktop**.

> Tải phiên bản mới nhất qua CDN tốc độ cao tại [vitinhhoangduc.com/download](https://vitinhhoangduc.com/download) hoặc kho lưu trữ dự phòng [GitHub Releases](https://github.com/MichaelHuy/hdaipro/releases/latest).

---

## [v1.0.5] — 2026-12-18

### ✨ Điểm Mới (Mới)

- **Tải Nhanh Kênh Đôi CDN & Tải Song Song Đa Luồng (Auto-Update + Cài Đặt):** Kích hoạt kênh phân phối tốc độ cao Cloudflare R2 Edge CDN làm nguồn ưu tiên kèm dự phòng GitHub Mirror cho hệ thống tự động cập nhật và trình cài đặt nhanh trên macOS; bổ sung cơ chế tải song song **4 luồng HTTP Range** trong bộ tự động cập nhật macOS và **8 luồng HTTP Range** trong trình cài đặt nhanh (kèm tự nối lại đúng vị trí nếu rớt mạng) để rút ngắn đáng kể thời gian tải bộ cài đặt.
- **Cổng Tải Xuống Kênh Đôi & Khởi Tạo Dự Án Trực Tiếp Qua Liên Kết Trợ Lý AI (`0 Credit`):** Bảng tải xuống và hộp thoại đối chiếu mã băm `SHA-256` đồng bộ song song 2 đường dẫn tải (CDN tốc độ cao + GitHub Mirror) cho cả **4 nền tảng** (**macOS Apple Silicon**, **macOS Intel**, **Windows 10/11**, **Linux `.deb` / `.AppImage`**); nút liên kết Trợ Lý AI ngay từ màn hình Tạo mới tạo liên kết `hdaipro://` chế độ khởi tạo giúp trợ lý AI cục bộ nhận diện chính xác phân hệ đang mở và hướng dẫn dựng video từ chủ đề, kịch bản hoặc đường link.
- **Tự Động Lưu Bản Nháp & Chế Độ Trợ Lý AI Phân Tích Trước Khi Sửa (`0 Credit`):** Khi sao chép liên kết chia sẻ `hdaipro://` từ các xưởng dựng video, ứng dụng tự động lưu đầy đủ các bước đang chỉnh sửa chưa lưu để trợ lý AI đọc đúng trạng thái mới nhất; đồng thời bổ sung quy trình **Phân Tích & Tư Vấn Trước Khi Sửa** (đọc kiểm định 3 cổng và đề xuất 3–5 phương án nâng cấp để bạn chọn trước khi áp dụng) cùng thông báo hướng dẫn kết nối nhanh 1 chạm khi chưa ghép nối trợ lý AI.
- **Nhận Kịch Bản Video Bán Hàng Từ Web Qua Liên Kết Sâu & Bảng Nhớ Tạm (`0 Credit`):** Hỗ trợ mở thẳng kịch bản sản phẩm từ trang xu hướng trên web về xưởng Video Bán Hàng qua liên kết `hdaipro://` hoặc tự động nhận diện an toàn đúng định dạng mã kịch bản `TP-XXXXXX` trong bảng nhớ tạm (chỉ lọc đúng mã kịch bản, không chuyển tiếp nội dung khác) để khôi phục nhanh vào bảng phân cảnh với `0 Credit`.

### 🛠️ Đã Sửa

- **Nạp ổn định danh mục giọng đọc Vbee trong ứng dụng Desktop (`file://`):** Chuẩn hóa đường dẫn gọi danh mục giọng đọc và hàng đợi tải song song khi chạy ứng dụng đóng gói cục bộ, đảm bảo danh sách giọng đọc và hệ số điểm hiển thị chính xác.
- **Chống nhiễu báo cáo khi tiến trình GPU Chromium tự phục hồi:** Phân loại đúng mã thoát khôi phục ngữ cảnh đồ họa (`exitCode 34`) và kiểm soát ngưỡng lặp sự cố để giữ cảnh xem trước Video Studio ổn định, không gửi cảnh báo sai khi kết xuất lâu.
- **Chuẩn hóa nhận diện chế độ vận hành trong gói ứng dụng:** Đảm bảo gói ứng dụng phát hành luôn chạy ở chế độ sản xuất (`production`) và định vị chính xác tài nguyên đóng gói kèm bộ lọc bảo vệ lỗi đầu cuối.
- **Khóa chặt kiểm tra mã băm `SHA256SUMS.txt` theo chế độ Fail-Closed:** Ngăn chặn rơi ngược sang nguồn từ xa khi kiểm chứng gói cài đặt từ nguồn tùy chỉnh hoặc cục bộ không có bảng mã băm hợp lệ.

### 🔄 Thay Đổi

- **Rút gọn thời gian dò tốc độ kênh tải:** Ưu tiên chuyển thẳng sang CDN chính khi tốc độ đạt ngưỡng ổn định và lưu đệm ngắn hạn trạng thái kết nối để màn hình tải xuống phản hồi tức thì.
- **Siết chặt quy trình kiểm định & đóng gói Desktop đa nền tảng:** Đảm bảo chứng chỉ kiểm định trên máy Apple Silicon luôn đối chiếu khớp phiên bản và bản dựng mới nhất trước khi đóng dấu phát hành.

## [v1.0.4] — 2026-12-16

### ✨ Điểm Mới Nổi Bật Trong Bản Cập Nhật v1.0.4

- **Tăng Tốc Kết Xuất Phần Cứng VideoToolbox Trên Mac Apple Silicon & Bảo Vệ Bộ Nhớ Đa Luồng:** Tự động kích hoạt bộ mã hóa phần cứng Media Engine trên các dòng máy Mac M1 / M2 / M3 / M4 giúp xuất video `H.264` mát máy, nhanh vượt trội và kiểm soát chặt mức tiêu thụ bộ nhớ khi xử lý dự án dài, đồng thời tự động chuyển đổi mượt mà sang bộ mã hóa tương thích cao trên Windows, Linux và Mac chip Intel.
- **Tối Ưu Giọng Đọc Đa Ngôn Ngữ Cục Bộ (`-3.2 GB` RAM) & Xưởng Audio Bản Dài 60 Phút:** Cắt giảm hơn `3.2 GB` bộ nhớ khởi động cho động cơ nhân bản giọng nói cục bộ nhờ cơ chế nạp thông minh và bộ đệm hai tầng phản hồi tức thì cho toàn bộ 38 giọng mẫu cài sẵn; nâng cấp chuẩn hóa đọc số liệu, tiền tệ tiếng Việt tự nhiên và ra mắt không gian **Bản Dài** chuyên dựng thuyết minh, sách nói, podcast đêm khuya với Bàn trộn Âm thanh 4 Lớp chuẩn phát sóng (`-14 LUFS`).
- **Bộ 5 Kỹ Năng Đạo Diễn AI & Cơ Chế Tự Hiệu Chỉnh Thông Minh Trên Trạm Kết Nối Cục Bộ (`0 Credit`):** Mở rộng gói kỹ năng tự động đồng bộ 1 chạm cho 10 trợ lý AI trên máy tính cá nhân lên **5 cẩm nang đạo diễn chuyên sâu**; bổ sung phản hồi cảm biến tự hiệu chỉnh giúp trợ lý AI tự nhận biết tên công cụ hoặc tham số gõ nhầm và khắc phục tức thì chỉ trong một nhịp gọi mà không bị lặp lỗi.
- **Đạo Diễn Video Hướng Dẫn Cầm Tay Chỉ Việc (`1.0x`) & Chuyển Động Máy Quay Liền Mạch:** Bổ sung chế độ dựng video hướng dẫn thao tác phần mềm theo nhịp người thật `1.0x` trên cả khung ngang `16:9` lẫn khung dọc `9:16`, hỗ trợ trượt máy quay mượt mà giữa các vùng thao tác gần nhau mà không bị giật khung hình cùng hiệu ứng tâm điểm sáng rõ nét khi nhấp chuột.
- **Nạp Điểm Nhanh VietQR 1 Chạm Ngay Trong Xưởng Dựng & Thưởng Điểm Hội Viên Tự Động:** Cho phép quét mã nạp điểm bổ sung hạn dùng 365 ngày ngay trên hộp thoại thông báo mà không làm gián đoạn dự án đang mở, tự động cộng thêm mức điểm thưởng ưu đãi dành cho hội viên đang hoạt động trên cả **4 nền tảng chính thức**: **macOS Apple Silicon (M1+)**, **macOS Intel (x64)**, **Windows 10 / 11 (64-bit)** và **Linux Desktop (`.deb` / `.AppImage`)**.

## [v1.0.3] — 2026-12-14

### ✨ Điểm Mới Trong Phiên Bản v1.0.3

- Cải thiện hiệu năng xử lý dự án Video & Audio Studio trên máy trạm cá nhân.
- Nâng cao độ ổn định của trình kết xuất video và đồng bộ hóa giọng đọc AI.
- Tối ưu trải nghiệm giao diện người dùng và cơ chế cập nhật tự động.

## [v1.0.2] — 2026-12-11

### ✨ Điểm Mới Nổi Bật Trong Bản Cập Nhật v1.0.2

- **Trạm Kết Nối Trợ Lý AI Cục Bộ 1 Chạm (`0 Credit`) & Hoàn Tác Chỉnh Sửa Tức Thì:** Hỗ trợ kết nối nhanh các công cụ trợ lý AI quen thuộc ngay trên máy tính cá nhân với 35 tác vụ điều khiển xưởng dựng video tự động nhận diện khung cảnh và dự án đang mở; tích hợp bảng đối chiếu nội dung Trước / Sau trực quan kèm nút **Hoàn Tác 1 Chạm** ngay trên giao diện Studio và cơ chế bảo vệ hạn mức điểm an toàn ngay cả khi đường truyền mạng chập chờn.
- **Chỉnh Sửa Kéo-Thả Trực Tiếp Trên Khung Xem Trước & Bố Cục Hướng Dẫn Phần Mềm Chuyên Dụng:** Cho phép chạm, kéo và căn chỉnh vị trí khung hình trực tiếp ngay trên màn hình Live Preview mà không cần nhập tọa độ thủ công; bổ sung mẫu khung hình hướng dẫn thao tác ứng dụng sắc nét chuẩn vùng an toàn `9:16` (chế độ dọc cao và toàn màn hình) cùng bộ gợi ý 3 góc triển khai kịch bản đa chiều trong NoVoice Studio.
- **Kho Nhạc Nền Cá Nhân Tự Chủ Bản Quyền & Cá Nhân Hóa Bộ Nhận Diện Thương Hiệu Kênh:** Nạp và quản lý kho nhạc nền riêng ngay trên máy tính cá nhân, đồng bộ mượt mà vào kho dự án mà không lo xung đột bản quyền âm thanh khi đăng tải lên mạng xã hội; lưu trữ độc lập các Bộ Nhận Diện Thương Hiệu (bảng màu, phông chữ, phong cách phụ đề) theo từng tài khoản và từng kênh nội dung.
- **Tăng Tốc Phản Hồi Giao Diện Mượt Mà & Tự Động Phục Hồi Tệp Dự Án Trên Cả 4 Phân Hệ:** Tách riêng luồng xử lý dữ liệu nền và kiểm chứng tệp dung lượng lớn sang tiến trình độc lập giúp thao tác chuyển cảnh luôn mượt mà ở 60 khung hình/giây, tự động thu hồi bộ nhớ đệm đa phương tiện khi mở nhiều dự án liên tiếp và bổ sung cơ chế lưu dự phòng tự phục hồi chống hỏng dữ liệu khi mất điện đột ngột trên cả 4 xưởng dựng.
- **Gia Cố Khóa Toàn Vẹn Ứng Dụng & Nâng Cấp Tự Động Ổn Định Trên 4 Hệ Điều Hành:** Tối ưu hóa trình phát nháp và xuất video ngang `16:9` trong Tạo Video Từ Audio, tự động ẩn thông tin định danh cá nhân khi xuất nhật ký hỗ trợ kỹ thuật và đồng bộ bộ cài đặt gọn nhẹ trên cả **4 nền tảng**: **macOS Apple Silicon (M1+)**, **macOS Intel (x64)**, **Windows 10 / 11 (64-bit)** và **Linux Desktop (`.deb` / `.AppImage`)**.

## [v1.0.1] — 2026-12-08

### ✨ Điểm Mới Nổi Bật Trong Bản Cập Nhật v1.0.1

- **Bàn Giao Đăng Bài Sang Điện Thoại Qua Mã QR Mạng Nội Bộ & Gia Cố Tải Lên Facebook Reels:** Quét mã QR trực tiếp ngay trong Trung Tâm Đa Kênh để chuyển tức thì video đã dựng kèm nội dung mô tả và thẻ chủ đề sang điện thoại kết nối cùng mạng Wi-Fi (thuận tiện gắn nhạc thịnh hành trên ứng dụng TikTok di động); nâng cao độ ổn định khi truyền tải tệp video dung lượng lớn lên Facebook Reels, đồng bộ điều hướng nhanh giữa các tab quản lý kênh và khóa chống chạy trùng lịch phát sóng tự động.
- **Tự Động Nhận Diện Bộ Nhận Diện Thương Hiệu Kênh (`0 Credit`) & Lưu Bền Vững Video Kết Xuất Phần Cứng:** Tự động phát hiện bảng màu, phông chữ và phong cách hiển thị theo từng kênh nội dung trong Video Studio hoàn toàn miễn phí (`0 Credit`); tự động lưu trữ bền vững tệp video `.mp4` kết xuất từ bộ mã hóa phần cứng tốc độ cao vào thẳng kho dự án trên máy tính để xem lại, hậu kỳ tiếp hoặc lên lịch đăng đa kênh bất cứ lúc nào.
- **Cách Ly Bố Cục 3 Lớp Sắc Nét & Tối Ưu Hóa Tìm Cảnh Quay Minh Họa (B-Roll):** Chuẩn hóa kiến trúc hiển thị 3 lớp độc lập (Lớp nền hình ảnh, Lớp khung thông tin và Lớp phụ đề nhịp đọc) giúp chữ hiển thị rõ ràng, không chồng lấn trên cả khung hình dọc `9:16` lẫn khung hình ngang `16:9`; gom lô từ khóa tìm cảnh quay minh họa mượt mà hơn và giữ nguyên nội dung gốc khi trích xuất bài viết từ liên kết web mà không tự ý biên tập lại ngoài ý muốn.
- **Báo Giá Điểm Minh Bạch Theo Từng Công Đoạn & Bảo Vệ An Toàn Hạn Mức Dự Án:** Đối soát báo giá Credit rõ ràng trước khi khởi chạy các bước dựng video đồ họa và bảo vệ an toàn hạn mức điểm xuyên suốt từng công đoạn xử lý con trong cùng một phiên làm việc.
- **Đồng Bộ Trọn Vẹn 4 Hệ Điều Hành & Tinh Gọn Bộ Cài Đặt Chính Thức:** Chuẩn hóa thông tin pháp lý doanh nghiệp trong mục Giới Thiệu, nhận diện chính xác kiến trúc máy trên cổng tải xuống và tối ưu hóa gói ứng dụng đồng bộ trên cả **4 nền tảng**: **macOS Apple Silicon (M1+)**, **macOS Intel (x64)**, **Windows 10 / 11 (64-bit)** và **Linux Desktop (`.deb` / `.AppImage`)** giúp khởi động nhanh, gọn nhẹ và cập nhật tự động ổn định.

## [v1.0.0] — 2026-12-06

### ✨ Điểm Mới Nổi Bật Trong Phiên Bản Chính Thức v1.0.0

- **Kho Giọng Đọc Vbee Studio Khám Phá & Quy Đổi Điểm Minh Bạch (`1 Credit = 1.100 điểm` / `0 Credit` Khi Gắn Khóa Cá Nhân):** Duyệt nhanh danh mục giọng đọc Vbee theo vùng miền và phong cách, nghe thử mẫu giọng hoàn toàn miễn phí trước khi tạo, đối soát điểm tự động an toàn (hoàn điểm tức thì nếu gián đoạn) hoặc gắn trực tiếp Token Vbee cá nhân trong Cài Đặt để thu âm với chi phí `0 Credit`.
- **Gợi Ý Thể Loại Tự Động `0ms` & Nghe Thử Nhanh `5 Giây` Hòa Âm Sử Thi 4 Lớp (`-14 LUFS`):** Tự động nhận diện 6 thể loại nội dung (Lịch sử, Sách nói, Tin tức, Sức khỏe, Kinh doanh, Kể chuyện đêm khuya) ngay khi dán kịch bản để đề xuất giọng đọc và nhạc nền phù hợp; cho phép nghe thử tức thì 5 giây bản phối 4 lớp (*Hào Khí Tiên Phong*, giao hưởng, không gian nền & tiếng động kỷ nguyên) hoàn toàn miễn phí trước khi xuất bản đầy đủ.
- **Ủy Quyền OAuth 2.0 1 Chạm (YouTube Shorts & Facebook Reels) & Nhân Bản Lịch Đăng Đa Kênh:** Kết nối trực tiếp kênh YouTube Shorts và Trang Facebook Reels bằng 1 cú nhấp chuột an toàn (kèm bàn giao nháp TikTok cô lập hồ sơ trình duyệt), hỗ trợ nhân bản lịch phát sóng đồng loạt sang nhiều kênh vệ tinh chỉ trong vài giây.
- **Lấy Công Thức Từ Video Mẫu (`0 Credit`) & Trạm Ghép Video Chuyên Nghiệp v3.0:** Phân tích nhịp cắt cảnh và đọc phụ đề trên khung hình ngay trên máy cá nhân không cần tải video lên đám mây; ghép siêu tốc 28 định dạng kèm nhân bản biến thể mở màn (Hook A/B Batch), 17 hiệu ứng chuyển cảnh, 72+ tiếng động, xuất phụ đề rời `.srt` chuẩn UTF-8 và ảnh bìa lưới 3:4 sắc nét.
- **Tạo Video Từ Audio Nâng Cao, Xưởng Mở Màn 4 Giây Đầu v2.1 & Hỗ Trợ Trọn Vẹn 4 Hệ Điều Hành:** Tách phụ đề Whisper ngoại tuyến cho bản thu dài 60+ phút, xuất thử 4 giây mở màn miễn phí và phát hành đồng bộ trên cả **4 nền tảng chính thức**: **macOS Apple Silicon (M1+)**, **macOS Intel (x64)**, **Windows 10 / 11 (64-bit)** và **Linux Desktop (`.deb` / `.AppImage`)** kèm Bác Sĩ Hệ Thống 3 Tầng và nâng cấp tự động liền mạch.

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
