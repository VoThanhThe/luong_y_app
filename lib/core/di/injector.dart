import 'package:get_it/get_it.dart';

import '../../features/appointment/data/repositories/local_appointment_repository.dart';
import '../../features/appointment/domain/repositories/appointment_repository.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../shared/cubit/locale_cubit.dart';
import '../storage/app_preferences.dart';
import '../utils/file_exporter.dart';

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
    // Dữ liệu mẫu trong bộ nhớ; có API thì thay bằng bản gọi API ở đây.
    ..registerLazySingleton<AppointmentRepository>(
      LocalAppointmentRepository.new,
    )
    ..registerLazySingleton(() => const FileExporter())
    // Nơi tạo Provider/BlocProvider lo việc đóng.
    ..registerFactory(() => AuthProvider(sl()))
    ..registerFactory(() => LocaleCubit(sl()));
}
