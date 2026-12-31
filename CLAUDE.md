# CLAUDE.md

Hướng dẫn cho Claude Code khi làm việc trên repo này. Trả lời người dùng bằng **tiếng Việt**.

## Tổng quan

App Flutter `luong_y_app`, tên hiển thị **Lương Y**: ứng dụng chăm sóc sức khoẻ & đặt lịch khám cho bệnh nhân (Android & iOS). Mô tả nghiệp vụ từng màn nằm ở [`README.md`](README.md).

Kiến trúc **Clean Architecture + feature-first**, state bằng **Cubit/Bloc**, đa ngôn ngữ bằng **l10n (`gen-l10n`)**. Chi tiết ở [`product-structure.md`](product-structure.md), đọc file đó trước khi thêm feature mới. Quy tắc tính năng Lịch hẹn, đặt lịch khám nằm ở [`docs/appointment-rules.md`](docs/appointment-rules.md), đọc trước khi sửa feature `appointment`.

ID ứng dụng: `vn.luongy.app` (mọi nền tảng).

Brand color: `AppColors.primaryColor` (`#16A6AF`). Font: `NotoSans`.

## Trạng thái chuyển đổi

Repo **đang chuyển** từ Provider sang kiến trúc trên. Các mục ghi "đích" bên dưới chưa chắc đã có trong code: kiểm tra `pubspec.yaml` và `lib/` trước khi dùng. Xong giai đoạn nào thì cập nhật bảng này.

| Hạng mục | Hiện tại | Đích | Xong |
|---|---|---|---|
| Đa ngôn ngữ | `gen-l10n`, file `.arb`, `LocaleCubit` | `gen-l10n`, file `.arb` | ☑ |
| Gỡ GetX | Đã gỡ khỏi code và `pubspec.yaml` | Không dùng GetX | ☑ |
| State | `provider` + `ChangeNotifier` (trừ `LocaleCubit`) | `flutter_bloc` (Cubit) | ☐ |
| DI | `get_it` (`core/di/injector.dart`) | `get_it` | ☑ |
| Điều hướng | `go_router` (`core/router/`) | `go_router` | ☑ |
| HTTP | `http`, URL viết cứng trong datasource | `dio` + `AppConfig` | ☐ |
| Xử lý lỗi | `throw AuthException` lên tận UI | `Either<Failure, T>` (dartz) | ☐ |

Luật trong lúc chuyển đổi:

- **Không viết thêm code mới bằng GetX hoặc Provider**: không `.tr`, `.obs`, `Obx`, `Get.to`, `Get.find`, `ChangeNotifier`.
- Không tự ý bắt đầu một giai đoạn chuyển đổi khi người dùng chưa yêu cầu. Thứ tự các giai đoạn ở mục 7 của `product-structure.md`.
- Không trộn việc chuyển đổi với thay đổi giao diện hay nghiệp vụ trong cùng một commit.

## Lệnh thường dùng

```bash
flutter pub get
flutter run
flutter analyze lib      # lint
flutter test             # chạy test
flutter gen-l10n         # sinh lại l10n sau khi sửa .arb
```

Dự án **chưa có flavor**: chỉ có một entrypoint `lib/main.dart`, không dùng `--flavor`.

Sau khi sửa code Dart, luôn chạy `flutter analyze lib` và `flutter test`.

## Cấu trúc & quy ước

- `lib/core/`: hạ tầng dùng chung (config, network, error, di, router, theme, localization, constants, utils).
- `lib/features/<feature>/`: 3 tầng `domain/`, `data/`, `presentation/` (`cubit/`, `screens/`, `widgets/`).
- `lib/shared/`: `widgets/` dùng lại toàn app và `cubit/` cho state toàn cục.
- Phụ thuộc: `presentation` & `data` → `domain`. `domain` là Dart thuần, không biết Flutter/Dio/JSON.
- Lỗi kỹ thuật = `Exception` (tầng data) → repository dịch sang `Failure` → cubit nhận `Either<Failure, T>`.
- Entity không chứa JSON; Model chứa `fromJson`/`toJson`.
- Feature chỉ có UI tĩnh thì **không** tạo sẵn `domain/` và `data/` rỗng.

Đặt tên:

- File `snake_case.dart`, class `PascalCase`.
- Màn hình: `xxx_screen.dart` / `XxxScreen` (không dùng `Page`).
- Cubit: `xxx_cubit.dart` + `xxx_state.dart`. Usecase: `xxx_use_case.dart`, mỗi file một hành động.

### Cubit / Bloc

- **Mặc định dùng Cubit.** Chỉ dùng Bloc khi cần xử lý luồng event, ví dụ debounce ô tìm kiếm.
- State bất biến, extends `Equatable`, đổi bằng `copyWith`.
- Cubit không nhận `BuildContext`, không điều hướng, không hiện toast, không chứa Dio/JSON.
- UI vẽ bằng `BlocBuilder`/`BlocSelector`; điều hướng, toast, snackbar nằm trong `BlocListener`.
- State cục bộ của widget (ẩn/hiện mật khẩu, focus, controller) giữ `setState`, không cần cubit.

### Điều hướng

- Path khai báo ở `AppRoutes`, route ở `app_router.dart`. Không dùng `Navigator.push` hay `MaterialPageRoute`.
- `context.push` để mở màn có nút quay lại, `context.go` để chuyển hẳn sang luồng khác.
- Việc ai được vào màn nào chỉ quyết định ở `resolveRedirect`. Đăng nhập, đăng xuất chỉ cần đổi trạng thái auth, màn hình không tự điều hướng.
- Màn con của tab cần che thanh dưới thì khai báo bằng `fullScreen(...)`.
- Màn gốc (onboarding, đăng nhập, khung 4 tab) bọc `DoubleBackToExit` trong route và không có nút quay lại.
- Dữ liệu cá nhân (số điện thoại...) truyền qua `extra`, không đưa vào path hay query.
- Thanh dưới (`AppBottomBar`) nổi trên nội dung: phần cuộn của màn tab phải chừa đáy `MediaQuery.paddingOf(context).bottom`.
- Modal và dialog mở trên navigator gốc, đóng bằng `Navigator.pop` với `context` **bên trong** modal.

### Đa ngôn ngữ (l10n)

- Ba ngôn ngữ: `vi` (mặc định, template), `en`, `zh`. Thêm key phải thêm **đủ cả ba** file `.arb`.
- UI gọi `context.l10n.signIn`. **Không viết cứng chuỗi người dùng nhìn thấy**, kể cả `title`, `label`, `hintText`, validator và snackbar.
- Key `camelCase`, theo ý nghĩa: `loginTitle`, `passwordRequired`. Không đặt kiểu `app_text_092` hay thêm hậu tố `_2`.
- Tham số dùng `{phoneNumber}`, không dùng `@phoneNumber`.
- `AppText` chỉ hiển thị chuỗi **đã dịch**: `AppText(context.l10n.signIn)`.
- Không sửa tay file `app_localizations*.dart` do Flutter sinh ra; file này được commit cùng `.arb`.
- Dữ liệu giả cho màn chưa có API đặt ở `SampleData`, không đưa vào `.arb`.

### Test

- Cây `test/` đi theo `lib/`; mock, phiên giả và widget bọc l10n dùng chung ở `test/helpers/test_helpers.dart`.
- Mock bằng `mocktail`, test cubit bằng `bloc_test`. Không gọi mạng thật.
- Mỗi cubit, repository, datasource mới phải có test, gồm cả nhánh lỗi.
- `arb_test.dart` báo lỗi khi ba file `.arb` lệch key, lệch tham số hoặc có key không dùng.

### UI

- Dùng lại widget có sẵn trong `lib/shared/widgets/`: `AppScaffold`, `AppText`, `CustomTextField`, `AppSearch`, `FCoreImage`, `AppModal`, `AppPopup`; toast qua `Toast.show.success/error/warning/info(context, ...)` (`.exit` dành cho xác nhận thoát), không dùng `SnackBar`.
- Nút bấm dùng `AppButton` / `.outlined` / `.text`; trạng thái chờ dùng `isLoading` hoặc `AppLoading`; kéo để tải lại dùng `AppRefreshIndicator`.
- Màu lấy từ `AppColors`/`AppGradients`, ảnh từ `AppImages`/`AppIcons`.
- Dùng `.withValues(alpha: ...)`, không dùng `withOpacity` (đã deprecated).

## Auth

Dùng làm mẫu sau khi chuyển đổi xong. Feature `appointment` cũng đã có `domain/` và `data/`, state bằng Cubit.

- Khởi động: chưa xem onboarding → `OnboardingScreen`; còn phiên → `MainNavigation`; ngược lại → `LoginScreen`.
- Đăng nhập: `POST https://apis-dev.xheroapp.com/users/authenticate`, body `{username, password, fromPlatform: "app"}`. Màn hình nhập số điện thoại và gửi vào `username`.
- Thành công khi HTTP 2xx **và** `status == true` hoặc `success == true`; dữ liệu ở `data.token`, `data.user`. Câu lỗi lấy từ `message`, rồi tới `msg`; nếu server không trả thì UI dịch theo `AuthErrorType`.
- Token và user lưu ở `flutter_secure_storage` (`auth.access_token`, `auth.user`). Khi mở app, token JWT quá hạn thì xoá phiên.
- **Chưa có refresh token** trong API đang dùng; đừng tự giả định có endpoint này.
- `SharedPreferences` chỉ lưu dữ liệu không nhạy cảm: `language`, `is_onboarding_completed`.

### Phần chưa hoàn thiện

- Đăng ký, quên mật khẩu, đặt lại và đổi mật khẩu mới có UI, chưa gọi API.
- `VerifyOtpScreen` **tự sinh OTP ở máy** và hiện lên toast để demo. Không được phát hành bản này.
- Trang chủ, Hồ sơ, Cài đặt dùng dữ liệu mẫu; Thông báo mới là màn tạm.
- Lịch hẹn chạy trọn luồng bằng `LocalAppointmentRepository` (dữ liệu mẫu trong bộ nhớ, QR và phiếu PDF mẫu, tự coi như đã nhận tiền). Không được phát hành bản này. Có API thì viết bản cài đặt mới và đổi một dòng ở `injector.dart`.

`README.md` đánh dấu hoàn thành nhiều tính năng chưa có trong code. Khi hai bên khác nhau, tin code.

## Quy trình làm việc

- Việc lớn (thêm feature, chuyển đổi, đổi kiến trúc): lên plan → đợi người dùng duyệt → làm trọn vẹn.
- Thêm feature: domain → data → presentation → DI → route → i18n → test.
- Chỉ commit hoặc push khi được yêu cầu.
- Không commit token, mật khẩu, keystore, tài khoản test.
- Không log token, mật khẩu hay dữ liệu sức khoẻ của người dùng.
