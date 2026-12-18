---
name: dgt-online-game-g1-g234-compliance
description: >-
  Kích hoạt khi: Studio hoặc nhà phát hành game (Publisher) chuẩn bị phát hành game mobile/PC/web tại thị trường Việt Nam hoặc qua Apple App Store/Google Play. Hướng dẫn phân loại trò chơi điện tử trên mạng (G1, G2, G3, G4), xin Giấy phép cung cấp dịch vụ trò chơi điện tử, quyết định phê duyệt nội dung kịch bản G1 và giấy xác nhận thông báo phát hành G2, G3, G4 theo NĐ 147/2024/NĐ-CP. Đầu ra: Bảng phân loại nhóm game (G1/G2/G3/G4) và báo cáo rà soát nội dung nhạy cảm trong game.
---

# Thủ tục cấp phép và thông báo phát hành trò chơi điện tử G1, G2, G3, G4

> **Nhóm chuyên môn:** TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân | **Repository:** `vbc-official/dgt-online-game-g1-g234-compliance`

## 1. Khi nào kích hoạt
- Studio hoặc nhà phát hành game (Publisher) chuẩn bị phát hành game mobile/PC/web tại thị trường Việt Nam hoặc qua Apple App Store/Google Play.
- Cần phân biệt rõ quy trình xin cấp phép G1 (có tương tác giữa nhiều người chơi với nhau qua máy chủ) và G2/G3/G4.
- Cần tích hợp hệ thống quản lý giờ chơi cho người dưới 18 tuổi (tối đa 180 phút/ngày) và phân loại độ tuổi game.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Nghị định 147/2024/NĐ-CP - quy định toàn diện về phân loại game G1, G2, G3, G4, điều kiện cấp phép và phát hành trò chơi điện tử trên mạng.
- Quy định về giới hạn thời gian chơi đối với người chơi dưới 18 tuổi (không quá 60 phút/ngày cho 1 game và 180 phút/ngày cho tổng các game).
- Quy định về thanh toán trong game, cấm mô phỏng cờ bạc/đổi thưởng và yêu cầu đặt máy chủ/bộ phận giải quyết khiếu nại tại Việt Nam.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Tài liệu thiết kế game (GDD)** | Mô tả cơ chế tương tác (PvP/PvE, chat, giao dịch vật phẩm), cốt truyện, hình ảnh nhân vật và bản đồ trong game. |
| **Hồ sơ bản quyền game** | Giấy chứng nhận đăng ký quyền tác giả hoặc Hợp đồng ủy quyền/li-xăng phát hành tại Việt Nam từ studio nước ngoài. |
| **Hạ tầng kỹ thuật & thanh toán** | Phương án đặt máy chủ tại Việt Nam, hệ thống xác thực SĐT, đếm giờ chơi trẻ em và kết nối cổng thanh toán hợp pháp. |
| **Thông tin doanh nghiệp phát hành** | ĐKKD có ngành nghề cung cấp dịch vụ trò chơi điện tử trên mạng, nhân sự quản trị và phương án kỹ thuật. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Phân loại chính xác nhóm game G1, G2, G3 hay G4
  - Xác định game G1 (nhiều người chơi tương tác với nhau thông qua hệ thống máy chủ của doanh nghiệp), G2 (chỉ tương tác giữa người chơi và máy chủ), G3 (nhiều người chơi nhưng không qua máy chủ), G4 (tải về chơi offline).
  - Rà soát nội dung game loại bỏ yếu tố xuyên tạc lịch sử, bạo lực cực đoan, bản đồ sai lệch chủ quyền hoặc cơ chế giống cờ bạc/đổi thưởng.

### Bước 2: Xin Giấy phép/Giấy chứng nhận cung cấp dịch vụ trò chơi điện tử
  - Đối với G1: Xin Giấy phép cung cấp dịch vụ trò chơi điện tử G1 trên mạng (thẩm định kỹ thuật và nhân sự).
  - Đối với G2, G3, G4: Xin Giấy chứng nhận đăng ký cung cấp dịch vụ trò chơi điện tử G2, G3, G4.

### Bước 3: Xin Quyết định phê duyệt nội dung kịch bản (G1) hoặc Thông báo phát hành (G2/G3/G4)
  - Chuẩn bị bản mô tả kịch bản chi tiết, ảnh chụp màn hình, video gameplay và bản cam kết tuân thủ gửi Cục PTTH&TTĐT.
  - Với G1: Chờ Quyết định phê duyệt nội dung, kịch bản từng trò chơi; với G2/G3/G4: Nộp hồ sơ thông báo phát hành và nhận Giấy xác nhận.

### Bước 4: Tích hợp kỹ thuật bắt buộc trong game trước khi mở server
  - Cài đặt hệ thống kiểm soát thời gian chơi cho người dưới 18 tuổi, hiển thị khuyến cáo Chơi quá 180 phút một ngày sẽ ảnh hưởng xấu đến sức khỏe.
  - Gắn nhãn phân loại độ tuổi (00+, 12+, 16+, 18+) và số Quyết định/Giấy xác nhận ở màn hình khởi động và trên App Store/Google Play.

### Bước 5: Công bố phát hành và báo cáo định kỳ
  - Đưa game lên store chính thức kèm thông tin giấy phép để tránh bị Apple/Google gỡ app tại thị trường Việt Nam.
  - Thực hiện báo cáo hoạt động phát hành game định kỳ 6 tháng/lần và hằng năm theo quy định.

## 5. Công thức & Quy tắc kiểm soát
- Quy tắc phân loại G1: Chỉ cần có tương tác giữa người chơi với nhau (PvP, bang hội, chat thế giới, đấu hạng trực tiếp) qua server -> Bắt buộc quy trình G1.
- Giới hạn giờ chơi dưới 18 tuổi: Tối đa 60 phút/ngày cho mỗi game và tổng không quá 180 phút/ngày cho tất cả game của nhà phát hành.
- Quy tắc Store: Mọi game phát hành tại Việt Nam trên App Store/Google Play bắt buộc phải khai báo số Quyết định G1 hoặc Giấy xác nhận G2/G3/G4.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Phát hành game có tính năng PvP/bảng xếp hạng trực tuyến nhưng lại khai báo là game G2/G4 để né thủ tục phê duyệt kịch bản G1.
- [!] Quên kiểm tra kỹ bản đồ, trang phục hoặc lời thoại trong game nhập khẩu từ nước ngoài dẫn đến bị từ chối cấp phép.
- [!] Tích hợp cổng nạp tiền (in-app purchase) hoặc thẻ cào nhưng chưa có Quyết định phê duyệt nội dung game.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân loại nhóm game (G1/G2/G3/G4) và báo cáo rà soát nội dung nhạy cảm trong game.
- [ ] Hồ sơ xin Giấy phép/Giấy chứng nhận cung cấp dịch vụ trò chơi điện tử theo NĐ 147/2024/NĐ-CP.
- [ ] Hồ sơ phê duyệt kịch bản game G1 hoặc Thông báo phát hành game G2/G3/G4 kèm video/ảnh gameplay.
- [ ] Checklist tích hợp kỹ thuật trong game (xác thực SĐT, đếm giờ chơi <18 tuổi, nhãn độ tuổi, khuyến cáo sức khỏe).
