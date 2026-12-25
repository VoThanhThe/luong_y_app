# Lương Y — Product Architecture

> Kiến trúc **đích** của ứng dụng Lương Y (Flutter) và lộ trình chuyển từ code hiện tại sang.
> Tiến độ chuyển đổi được theo dõi ở bảng trạng thái trong [`CLAUDE.md`](CLAUDE.md).

## Mục lục

1. [Nguyên tắc](#1-nguyên-tắc)
2. [Tech stack](#2-tech-stack)
3. [Cấu trúc thư mục](#3-cấu-trúc-thư-mục)
4. [Giải thích từng phần](#4-giải-thích-từng-phần)
5. [Luồng hoạt động](#5-luồng-hoạt-động)
6. [Thêm feature mới](#6-thêm-feature-mới)
7. [Lộ trình chuyển đổi](#7-lộ-trình-chuyển-đổi)

---

## 1. Nguyên tắc

**Clean Architecture** kết hợp **feature-first**. Mỗi feature có tối đa 3 tầng:

```
   presentation  ──►  domain  ◄──  data
   (Flutter/UI)     (Dart thuần)   (API/storage)
```

- `domain` không import Flutter, Dio hay JSON.
- `presentation` và `data` cùng phụ thuộc `domain`, không biết về nhau.
- Chỉ tạo tầng khi cần: màn tĩnh như FAQ, Thông tin ứng dụng chỉ có `presentation/`.

---

## 2. Tech stack

| Mục đích | Hiện tại | Đích |
|---|---|---|
| State management | `provider`, `flutter_bloc` (`LocaleCubit`) | `flutter_bloc` + `equatable` |
| Đa ngôn ngữ | `flutter_localizations` + `intl` (`gen-l10n`) | Giữ nguyên |
| Điều hướng | `go_router` | Giữ nguyên |
| Dependency injection | `get_it` | Giữ nguyên |
| REST client | `http` | `dio` |
| Xử lý lỗi | `throw` | `dartz` (`Either`) |
| Lưu phiên đăng nhập | `flutter_secure_storage` | Giữ nguyên |
| Lưu ngôn ngữ, cờ onboarding | `shared_preferences` | Giữ nguyên |
| Ảnh, toast, log, mở link | `cached_network_image`, `flutter_svg`, `Toast`, `logger`, `url_launcher` | Giữ nguyên |

Gỡ khi chuyển đổi xong: `provider`, `http`. Đã gỡ: `get`, `flutter_localization`.

Chưa dùng `freezed`, `injectable`, `hydrated_bloc`: quy mô hiện tại chưa cần codegen, và `shared_preferences` đã đủ để nhớ ngôn ngữ.

---

## 3. Cấu trúc thư mục

```
l10n.yaml                              # cấu hình gen-l10n
lib/
├── main.dart                          # khởi tạo binding, DI, splash → runApp
├── app/
│   └── app.dart                       # MaterialApp.router, theme, locale, BlocProvider toàn cục
│
├── core/
│   ├── config/app_config.dart         # base URL, timeout
│   ├── constants/                     # app_images, app_icons, api_endpoints
│   ├── di/injector.dart               # đăng ký get_it
│   ├── error/
│   │   ├── exceptions.dart            # ServerException, NetworkException...
│   │   └── failure.dart               # ServerFailure, NetworkFailure...
│   ├── localization/
│   │   ├── l10n/                      # app_vi.arb (template), app_en.arb, app_zh.arb + file sinh ra
│   │   └── l10n_extension.dart        # context.l10n
│   ├── network/
│   │   ├── dio_client.dart
│   │   └── auth_interceptor.dart      # gắn Bearer token, báo hết phiên khi 401
│   ├── router/
│   │   ├── app_router.dart            # khai báo route + redirect
│   │   └── app_routes.dart            # hằng số path
│   ├── storage/app_preferences.dart   # language, is_onboarding_completed
│   ├── theme/                         # app_theme, app_colors, app_gradients
│   └── utils/                         # app_utils, validators
│
├── features/
│   ├── auth/                          # FEATURE MẪU
│   │   ├── domain/
│   │   │   ├── entities/              # auth_user, auth_session
│   │   │   ├── repositories/auth_repository.dart
│   │   │   └── usecases/              # login, logout, restore_session
│   │   ├── data/
│   │   │   ├── models/auth_user_model.dart
│   │   │   ├── datasources/           # auth_remote_data_source, auth_local_data_source
│   │   │   └── repositories/auth_repository_impl.dart
│   │   └── presentation/
│   │       ├── cubit/                 # auth_cubit (phiên), login_cubit (form)
│   │       ├── screens/               # login, register, forgot/reset/change_password, verify_otp
│   │       └── widgets/
│   ├── onboarding/presentation/
│   ├── navigation/presentation/       # main_navigation: khung 5 tab
│   ├── home/presentation/
│   ├── profile/presentation/
│   ├── notification/presentation/
│   ├── appointment/presentation/
│   └── utility/presentation/          # tiện ích, FAQ, thông tin ứng dụng
│
└── shared/
    ├── cubit/locale_cubit.dart        # ngôn ngữ hiện tại
    └── widgets/                       # AppScaffold, AppText, Toast, DoubleBackToExit...
```

Các feature đang chỉ có UI sẽ được thêm `domain/` và `data/` khi có API thật.

---

## 4. Giải thích từng phần

### 4.1. `domain/`

Entity thuần, interface repository và usecase. Mỗi usecase là một hành động.

```dart
abstract interface class AuthRepository {
  Future<Either<Failure, AuthSession>> login({
    required String username,
    required String password,
  });
  Future<AuthSession?> restoreSession();
  Future<void> logout();
}
```

### 4.2. `data/`

- **Model** đọc/ghi JSON. `AuthUser.fromJson/toJson` hiện nằm trong entity, sẽ chuyển sang `AuthUserModel`.
- **Datasource** gọi API hoặc storage, ném `Exception` khi lỗi.
- **Repository impl** là nơi duy nhất đổi `Exception` thành `Failure`.

```dart
@override
Future<Either<Failure, AuthSession>> login({
  required String username,
  required String password,
}) async {
  try {
    final session = await _remote.login(username: username, password: password);
    await _local.save(session);
    return Right(session);
  } on ServerException catch (e) {
    return Left(ServerFailure(e.message));
  } on NetworkException {
    return const Left(NetworkFailure());
  }
}
```

`Failure` mang câu lỗi từ server nếu có. Lỗi phát sinh ở app (mất mạng, timeout) chỉ mang **loại lỗi**; UI chọn câu tương ứng từ l10n, vì cubit và repository không có `BuildContext`.

### 4.3. `presentation/` với Cubit

```dart
enum LoginStatus { initial, loading, success, failure }

class LoginState extends Equatable {
  const LoginState({this.status = LoginStatus.initial, this.failure});

  final LoginStatus status;
  final Failure? failure;

  @override
  List<Object?> get props => [status, failure];
}

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._login) : super(const LoginState());

  final LoginUseCase _login;

  Future<void> submit({required String username, required String password}) async {
    if (state.status == LoginStatus.loading) return;
    emit(const LoginState(status: LoginStatus.loading));
    final result = await _login(username: username.trim(), password: password);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => LoginState(status: LoginStatus.failure, failure: failure),
        (_) => const LoginState(status: LoginStatus.success),
      ),
    );
  }
}
```

| Cubit | Phạm vi | Việc |
|---|---|---|
| `AuthCubit` | Toàn app | Khôi phục phiên, giữ user, đăng xuất |
| `LocaleCubit` | Toàn app | Đọc, đổi và lưu ngôn ngữ |
| `LoginCubit` | Màn đăng nhập | Gửi form, trạng thái loading/lỗi |
| `HomeCubit`, `ProfileCubit` | Từng màn | Ẩn/hiện app bar khi cuộn, sau này tải dữ liệu |

Khi `LoginCubit` thành công, `BlocListener` ở màn login báo cho `AuthCubit` nạp lại phiên; router tự chuyển trang. Hai cubit không gọi trực tiếp nhau.

`HomeCubit` và `ProfileCubit` nhận `double pixels`, không nhận `ScrollNotification`, để cubit không phụ thuộc widget.

### 4.4. Đa ngôn ngữ

`l10n.yaml`:

```yaml
arb-dir: lib/core/localization/l10n
template-arb-file: app_vi.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
nullable-getter: false
preferred-supported-locales: [vi, en, zh]
```

Trong `pubspec.yaml`, mục `flutter:` có `generate: true`.

```json
{
  "@@locale": "vi",
  "signIn": "ĐĂNG NHẬP",
  "otpSentToPhone": "Mã xác thực (OTP) đã được gửi đến số điện thoại\n{phoneNumber}",
  "@otpSentToPhone": {
    "placeholders": { "phoneNumber": { "type": "String" } }
  }
}
```

```dart
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

AppText(context.l10n.signIn)
AppText(context.l10n.otpSentToPhone(phone))
```

Quy tắc đã dùng khi đổi từ bộ key cũ:

| Trường hợp | Cũ | Mới |
|---|---|---|
| Key vô nghĩa | `app_text_094` | `password` |
| Key trùng | `log_out`, `log_out_2` | `logOut` |
| Trùng từ khoá Dart | `continue` | `continueAction` |
| Tham số | `@phoneNumber` | `{phoneNumber}` |
| Câu có link ở giữa | `app_text_005` + `app_text_118` | `termsPrefix`, `termsAndConditions`, `termsConjunction`, `privacyPolicy` |
| Dữ liệu mẫu | `profile_name`, `profile_phone_number`, `news_date` | Không đưa vào `.arb` |

`AppText` chỉ nhận chuỗi đã dịch và lo cỡ chữ theo thiết bị.

### 4.5. Điều hướng

Dùng `go_router`. Hàm `resolveRedirect` trong `core/router/app_router.dart` quyết định theo thứ tự (hiện đọc `AuthProvider`, giai đoạn 4 đổi sang `AuthCubit`):

1. Chưa xem onboarding → `/onboarding`.
2. Đang khôi phục phiên → `/splash`.
3. Chưa đăng nhập → `/login` (trừ đăng ký, quên mật khẩu, OTP).
4. Đã đăng nhập mà đang ở màn auth → `/home`.

Năm tab dùng `StatefulShellRoute.indexedStack` để giữ trạng thái từng tab; tab chỉ được dựng khi mở lần đầu. Dialog và bottom sheet vẫn đóng bằng `Navigator.pop`.

### 4.6. Dependency injection

```dart
final sl = GetIt.instance;

sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()));
sl.registerLazySingleton(() => LoginUseCase(sl()));
sl.registerLazySingleton(() => AuthCubit(sl(), sl()));   // toàn app
sl.registerFactory(() => LoginCubit(sl()));              // theo màn hình
```

Cubit theo màn hình cung cấp bằng `BlocProvider(create:)`; cubit singleton dùng `BlocProvider.value`. Chỉ gọi `sl` ở `app.dart`, router và nơi tạo `BlocProvider`.

### 4.7. Network

Base URL đặt trong `AppConfig`, path trong `ApiEndpoints`. `AuthInterceptor` gắn `Authorization: Bearer <token>`. API hiện chưa có refresh token nên khi request đã đăng nhập nhận 401: xoá phiên và đưa về màn đăng nhập.

---

## 5. Luồng hoạt động

Người dùng bấm **Đăng nhập**:

```
1. LoginScreen            ──►  LoginCubit.submit(username, password)
2. LoginCubit             ──►  emit(loading)                 → nút hiện spinner
3. LoginUseCase           ──►  AuthRepository.login()        [interface]
4. AuthRepositoryImpl     ──►  AuthRemoteDataSource          → POST /users/authenticate
5. JSON                   ──►  model → AuthSession           → lưu secure storage
6. Repository             ──►  Right(session) | Left(failure)
7. LoginCubit             ──►  emit(success) | emit(failure)
8. BlocListener           ──►  failure: báo lỗi · success: AuthCubit nạp phiên
9. AuthCubit              ──►  authenticated → router chuyển vào /home
```

Người dùng **đổi ngôn ngữ**: `UtilitiesScreen` → `LocaleCubit.change('en')` → lưu `SharedPreferences` → `MaterialApp.router` nhận `locale` mới → toàn app vẽ lại.

---

## 6. Thêm feature mới

Ví dụ `appointment` khi có API:

1. **domain**: entity, interface repository, usecase.
2. **data**: model, datasource, repository impl.
3. **presentation**: cubit + state, screens, widgets.
4. **DI**: đăng ký ở `core/di/injector.dart`.
5. **Router**: thêm path và route ở `core/router/`.
6. **i18n**: thêm key vào đủ 3 file `.arb`, chạy `flutter gen-l10n`.
7. **Test**: cubit và repository, gồm cả nhánh lỗi.
8. Chạy `flutter analyze lib` và `flutter test`.

---

## 7. Lộ trình chuyển đổi

Mỗi giai đoạn là một thay đổi riêng, app vẫn chạy được và test vẫn qua sau từng giai đoạn. Giao diện giữ nguyên.

| # | Giai đoạn | Nội dung | Hoàn tất khi |
|---|---|---|---|
| 1 ✅ | l10n + `LocaleCubit` | Tạo `.arb`, thay `.tr` và chuỗi viết cứng, viết lại `AppText`, bỏ `core/lang/`, gỡ `get`, thêm unit test | Không còn GetX; đổi được cả 3 ngôn ngữ |
| 2 ✅ | Điều hướng | `go_router`, bỏ `AuthGate` và `MaterialPageRoute` | Mọi màn đi qua router |
| 3 | Nền tảng auth | `get_it` (đã xong), `dio`, `Failure`, `Either`, tách model khỏi entity | Gỡ được `http` |
| 4 | Cubit | Thay 3 provider bằng cubit, nối nút Đăng xuất | Gỡ được `provider` |
| 5 | Dọn dẹp | Xếp file vào `presentation/`, chuyển theme, gỡ package thừa, cập nhật `README.md` | Analyze sạch, test qua |

Đến hết giai đoạn 3, router và DI tạm làm việc với `AuthProvider`; giai đoạn 4 mới thay bằng `AuthCubit`.

Ngoài phạm vi chuyển đổi, làm riêng khi có API: OTP thật, đăng ký, quên/đổi mật khẩu, đặt lịch, thông báo.
