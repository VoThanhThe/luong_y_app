import 'package:get_it/get_it.dart';

import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../shared/cubit/locale_cubit.dart';
import '../storage/app_preferences.dart';

final sl = GetIt.instance;

/// Phần chạm tới nền tảng (mạng, storage) do người gọi tạo sẵn, nhờ vậy test
/// chỉ cần truyền bản giả.
void configureDependencies({
  required AppPreferences preferences,
  required AuthRepository authRepository,
}) {
  sl
    ..registerSingleton(preferences)
    ..registerSingleton<AuthRepository>(authRepository)
    // Nơi tạo Provider/BlocProvider lo việc đóng.
    ..registerFactory(() => AuthProvider(sl()))
    ..registerFactory(() => LocaleCubit(sl()));
}
