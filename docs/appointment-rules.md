# Quy tắc tính năng Lịch hẹn

Nguồn quy tắc duy nhất cho tab **Lịch hẹn** và luồng **Đặt lịch khám**. Đọc trước khi sửa `lib/features/appointment/`. Đổi quy tắc thì sửa file này trước, sửa code sau.

- Mockup: https://claude.ai/artifact/1HYu7xYJhXkCqXWtPfNeHb (chỉ chủ sở hữu mở được).
- Quy ước code chung: [`CLAUDE.md`](../CLAUDE.md) và [`product-structure.md`](../product-structure.md).
- Trạng thái: đã có đủ giao diện và logic, chạy bằng **dữ liệu mẫu ở local**. Chưa có API, xem mục 7.

Mục có dấu **(tạm)** là giá trị đề xuất, phòng khám phải xác nhận trước khi phát hành. Danh sách ở mục 8.

## 1. Từ ngữ

| Từ | Nghĩa |
|---|---|
| Lịch hẹn | Một lần khám đã giữ chỗ: người khám, cơ sở, chuyên khoa, bác sĩ, giờ |
| Người khám | Người được khám: chủ tài khoản hoặc người thân |
| Bệnh viện/Phòng khám | Nơi khám người dùng chọn từ danh sách; trong tài liệu gọi tắt là "cơ sở" |
| Giữ chỗ | Khóa tạm khung giờ trong lúc chờ thanh toán |
| Phiếu khám | File PDF do server tạo, có dấu "Đã thanh toán", dùng tại quầy |

## 2. Trạng thái

Trạng thái do **server** quyết định, app chỉ hiển thị.

| Trạng thái | Tab | Chữ phụ trên card | Màu | Nút ở đáy card |
|---|---|---|---|---|
| `awaitingPayment` | Chờ duyệt | Chưa thanh toán | Cam | Hủy lịch, Thanh toán |
| `pendingApproval` | Chờ duyệt | Đã thanh toán | Cam | Hủy lịch |
| `confirmed` | Chờ tiếp nhận | Còn N ngày | Xanh chủ đạo | Hủy lịch, Đổi lịch, Phiếu khám |
| `completed` | Hoàn tất | Có kết quả / Chờ kết quả | Xanh lá | Đặt lại, Xem kết quả (khi đã có) |
| `cancelled` | Đã hủy | Theo lý do, xem dưới | Đỏ | Đặt lại |

Chữ phụ của `cancelled`: Bạn đã hủy, Phòng khám từ chối, Hết hạn thanh toán, Không đến.

Chuyển trạng thái được phép:

```text
awaitingPayment ─ đã nhận tiền, có chọn bác sĩ ─────────► confirmed
awaitingPayment ─ đã nhận tiền, phòng khám xếp bác sĩ ──► pendingApproval
awaitingPayment ─ hết giờ giữ chỗ / người dùng hủy ─────► cancelled
pendingApproval ─ phòng khám duyệt ─────────────────────► confirmed
pendingApproval ─ phòng khám từ chối / người dùng hủy ──► cancelled
confirmed       ─ khám xong ────────────────────────────► completed
confirmed       ─ hủy / không đến ──────────────────────► cancelled
```

`completed` và `cancelled` là trạng thái cuối. "Đặt lại" tạo lịch mới, không mở lại lịch cũ.

## 3. Quy tắc nghiệp vụ

**Duyệt**
- Thu tiền trước. Trả tiền xong và giờ còn giữ thì **tự duyệt**.
- Chỉ duyệt tay khi người dùng chọn "Để phòng khám sắp xếp" bác sĩ.

**Giữ chỗ và thanh toán**
- Giữ chỗ 15 phút **(tạm)**, tính từ lúc bấm "Xác nhận và thanh toán". Đồng hồ theo hạn chót server trả về, không tự đếm từ lúc mở màn.
- Thoát giữa chừng vẫn trả tiếp được từ card, miễn còn hạn.
- Số tiền, tài khoản, nội dung chuyển khoản và chuỗi VietQR đều lấy từ server. Không viết cứng trong app.
- Chỉ báo "Đã thanh toán" khi server xác nhận đã nhận tiền. Nút "Kiểm tra thanh toán" chỉ hỏi lại server.
- Chuyển thiếu, thừa hoặc trả sau khi hết hạn: phòng khám đối soát. App hiện trạng thái server trả và cách liên hệ.
- Phí khám lấy từ server. Với BHYT, phần được chi trả tính tại quầy **(tạm)**; app không tự tính quyền lợi BHYT.

**Đổi lịch**
- Trước giờ khám ít nhất 24 giờ, tối đa 1 lần, cùng mức phí **(tạm)**. Không phải trả tiền lại.

**Hủy và hoàn tiền**
- Bắt buộc chọn lý do và xác nhận trước khi hủy.
- Chưa thanh toán: hủy ngay, không nhắc tới hoàn tiền.
- Hủy trước ít nhất 24 giờ: hoàn 100% **(tạm)**.
- Hủy muộn hơn hoặc không đến: không tự động hoàn, hướng dẫn liên hệ phòng khám **(tạm)**.
- Phòng khám từ chối hoặc hủy: luôn hoàn 100%.
- Chi tiết lịch đã hủy luôn hiện "Lý do hủy": người dùng hủy thì là lý do đã chọn, phòng khám hủy thì là nội dung phòng khám ghi (`clinicCancelNote`, server **bắt buộc** trả về), hết hạn hoặc không đến thì app tự giải thích.

## 4. Luồng đặt lịch: 5 bước

| Bước | Nội dung | Điều kiện đi tiếp |
|---|---|---|
| 1. Thông tin | Đặt cho ai, họ tên, SĐT, giới tính, ngày sinh, bệnh viện/phòng khám, có BHYT hay không, tình trạng bệnh | Form hợp lệ |
| 2. Chọn lịch | Chuyên khoa, bác sĩ (không bắt buộc), ngày, giờ | Đã chọn ngày và giờ còn trống |
| 3. Kiểm tra | Xem lại, nút "Sửa" từng phần, chi phí, ô đồng ý | Đã tích ô đồng ý |
| 4. Thanh toán | VietQR to, số tiền, tải mã QR, chép số tài khoản và nội dung, đồng hồ giữ chỗ | Server xác nhận đã nhận tiền |
| 5. Phiếu khám | Phiếu PDF có dấu, tải và chia sẻ | Kết thúc |

- Quay lại bước trước không mất dữ liệu đã nhập.
- Đổi cơ sở, chuyên khoa hoặc bác sĩ thì xóa ngày giờ đã chọn.
- Giờ vừa bị người khác đặt: báo lỗi, đưa về bước 2, giữ nguyên phần còn lại.
- Từ bước 4, lịch đã được tạo: quay lại là về danh sách, không về bước 3.
- Từ bước 5, quay lại là về danh sách, không về thanh toán. Trường hợp duyệt tay thì chưa có phiếu, hiện "Đã thanh toán, đang chờ xếp bác sĩ".

### Kiểm tra dữ liệu nhập

| Trường | Bắt buộc | Quy tắc |
|---|---|---|
| Họ và tên | Có | Không rỗng sau khi bỏ khoảng trắng |
| Số điện thoại | Có | 10 số, bắt đầu bằng 0 |
| Giới tính | Có | Hai ô check, chỉ chọn một |
| Bệnh viện/Phòng khám | Có | Chọn ở màn riêng |
| Bảo hiểm y tế | Có | Hai ô check Có / Không, chỉ chọn một, không chọn sẵn |
| Ngày sinh | Có | Không ở tương lai |
| Tình trạng bệnh | Có | Tối đa 500 ký tự |

App **không** hỏi số thẻ BHYT hay nơi đăng ký ban đầu; chỉ nhắc mang thẻ BHYT hoặc CCCD khi đến khám.

Chủ tài khoản được điền sẵn từ hồ sơ và vẫn sửa được.

## 5. Quy tắc giao diện

- Card nền trắng; bên trong có khung màu ghi trạng thái (trái) và chữ phụ (phải); dưới là giờ, ngày, chuyên khoa, bác sĩ, cơ sở, người khám, ghi chú.
- Dùng **một** widget card nhận danh sách `actions`; không viết bốn card riêng.
- Không phân biệt trạng thái chỉ bằng màu: luôn có chữ đi kèm.
- Chạm card mở chi tiết. Số lượng chỉ hiện ở hai tab Chờ duyệt và Chờ tiếp nhận.
- Mỗi tab có đủ: đang tải, trống (kèm nút đặt lịch), lỗi (kèm nút thử lại), kéo để tải lại.
- Chờ duyệt, Chờ tiếp nhận: giờ khám gần nhất lên trước. Hoàn tất, Đã hủy: mới nhất lên trước.
- Ngày khám chọn theo tuần (`WeekDatePicker`), từ ngày mai, trong 14 ngày. Số trong vòng tròn là số lịch còn hiệu lực người dùng đã đặt ngày đó.
- Phiếu khám dạng giấy in (`TicketPaper`), không có phí khám hay chi tiết thanh toán, chỉ có dấu "Đã thanh toán". Bản trên app và PDF phải cùng nội dung.
- Nút tải, chia sẻ PDF nằm ở thanh dưới, chỉ hiện sau khi phiếu in ra hết. Lúc đó khe máy in mờ dần nhưng giữ chỗ, phiếu không được xê dịch.
- Hiệu ứng in phiếu chỉ chạy ngay sau khi thanh toán; mở lại từ danh sách thì hiện ngay để đưa tại quầy.
- Bệnh viện/phòng khám và chuyên khoa chọn ở màn riêng (`CatalogPickerScreen`), có ô tìm không phân biệt dấu. Cơ sở gom theo khu vực, thứ tự theo server trả về.
- Bác sĩ chọn ở màn riêng (`DoctorPickerScreen`) bằng radio, mặc định "Phòng khám sắp xếp bác sĩ". Mỗi lựa chọn ghi rõ khi nào có phiếu khám.
- Chưa biết khám khoa nào thì dùng "Kiểm tra triệu chứng" (`SymptomCheckScreen`): chọn chip, xác nhận, app gợi ý tối đa 3 chuyên khoa (`suggestDepartments`) và người dùng tự chọn. Luôn ghi rõ đây không phải chẩn đoán. Triệu chứng nguy hiểm (`isUrgent`) phải hiện lời nhắc gọi 115.
- Giờ kín chỗ vẫn hiện nhưng gạch ngang và không bấm được.
- Vùng bấm tối thiểu 44px. Dùng widget và màu có sẵn như trong `CLAUDE.md`.

## 6. Bảo mật

- Tình trạng bệnh, triệu chứng đã chọn, việc có BHYT là dữ liệu nhạy cảm: không log, không lưu `SharedPreferences`, không đưa vào path hay query, không gửi lên analytics.
- Ô đồng ý **không tích sẵn**. Server lưu thời điểm và nội dung đã đồng ý.
- Thông báo đẩy không ghi tình trạng bệnh hay chuyên khoa.
- Ở bản dùng dữ liệu mẫu, mã QR phải ghi rõ "QR mẫu" và không trỏ tới tài khoản thật; phiếu phải ghi rõ là bản mẫu.

## 7. Code và kế hoạch

| # | Giai đoạn | Trạng thái |
|---|---|---|
| 1 | Danh sách 4 tab, card | ☑ dữ liệu mẫu |
| 2 | Form bước 1 đến 3 | ☑ dữ liệu mẫu |
| 3 | Thanh toán, phiếu khám, chi tiết, hủy, đổi lịch | ☑ dữ liệu mẫu |
| 4 | Nối API, thanh toán thật, PDF từ server | ☐ cần backend và mục 8 đã chốt |

```text
lib/features/appointment/
├── domain/          entity, quy định (AppointmentPolicy), interface AppointmentRepository
├── data/            LocalAppointmentRepository, phiếu PDF mẫu
└── presentation/    cubit/, screens/, widgets/
```

Dữ liệu mẫu chỉ nằm trong bộ nhớ: tắt app là về ban đầu, đăng xuất rồi vào tài khoản khác vẫn thấy lịch cũ. Cố ý không ghi xuống máy vì là thông tin sức khỏe.

Khi có API:

1. Viết `AppointmentRepositoryImpl implements AppointmentRepository` trong `data/`, kèm model `fromJson`/`toJson` và datasource.
2. Đổi dòng đăng ký `AppointmentRepository` ở `lib/core/di/injector.dart`.
3. Dịch lỗi server sang `AppointmentErrorType`; phát `changes` sau mỗi thao tác tạo, trả tiền, hủy, đổi.
4. Trả `PaymentInfo.isSample = false` và chuỗi VietQR thật; bỏ chữ "Bản mẫu" (`ticketSample`) trên phiếu.
5. Xóa `LocalAppointmentRepository` và `sample_ticket_pdf.dart` nếu không còn dùng. Cubit và màn hình giữ nguyên.

Backend cần có: danh sách và chi tiết lịch hẹn; cơ sở, chuyên khoa, bác sĩ, giờ trống; tạo lịch kèm giữ chỗ; thông tin và trạng thái thanh toán; hủy, đổi lịch; phiếu PDF; người thân.

## 8. Phòng khám phải xác nhận

Các giá trị này là đề xuất để làm giao diện, chưa phải chính sách thật:

- [ ] Giữ chỗ 15 phút.
- [ ] Hạn 24 giờ để đổi, hủy và mức hoàn tiền.
- [ ] Số lần đổi lịch: 1.
- [ ] Mức phí khám; cách thu với người có BHYT.
- [ ] Cơ sở nào nhận khám BHYT và giấy tờ cần mang.
- [ ] Ai xử lý chuyển khoản sai và thời gian hoàn tiền.
- [ ] Mẫu phiếu khám và con dấu hợp lệ.
- [ ] Danh sách triệu chứng, chuyên khoa tương ứng và dấu hiệu cần cấp cứu (cần bác sĩ duyệt).
- [ ] Nội dung đồng ý sử dụng dữ liệu sức khỏe (cần người am hiểu pháp lý xem).
