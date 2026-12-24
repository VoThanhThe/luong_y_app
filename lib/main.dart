import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/constants/app_colors.dart';
import 'core/localization/l10n_extension.dart';
import 'core/storage/app_preferences.dart';
import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/home/providers/home_provider.dart';
import 'features/navigation/main_navigation.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/profile/providers/profile_provider.dart';
import 'shared/cubit/locale_cubit.dart';

void main() async {
  Logger.level = kReleaseMode ? Level.off : Level.debug;
  final binding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: binding);
  final preferences = AppPreferences(await SharedPreferences.getInstance());
  final authRepository = AuthRepositoryImpl(
    AuthRemoteDataSource(http.Client()),
    AuthLocalDataSource(const FlutterSecureStorage()),
  );
  runApp(MyApp(preferences: preferences, authRepository: authRepository));
}

class MyApp extends StatefulWidget {
  const MyApp({
    super.key,
    required this.preferences,
    required this.authRepository,
  });

  final AppPreferences preferences;
  final AuthRepository authRepository;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => FlutterNativeSplash.remove(),
    );
  }

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => HomeProvider()),
      ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ChangeNotifierProvider(
        create: (_) => AuthProvider(widget.authRepository),
      ),
      BlocProvider(create: (_) => LocaleCubit(widget.preferences)),
    ],
    child: BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) => MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => context.l10n.appName,
        locale: locale,
        theme: ThemeData(
          fontFamily: 'NotoSans',
          scaffoldBackgroundColor: AppColors.grayLightColor,
          primarySwatch: Colors.blue,
          textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 16)),
          textSelectionTheme: TextSelectionThemeData(
            selectionColor: AppColors.primaryColor.withValues(alpha: 0.5),
            cursorColor: AppColors.primaryColor,
          ),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AuthGate(preferences: widget.preferences),
      ),
    ),
  );
}

/// Màn gốc của app: chọn onboarding, đăng nhập hoặc trang chính.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key, required this.preferences});

  final AppPreferences preferences;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late bool _onboardingCompleted = widget.preferences.isOnboardingCompleted;

  Future<void> _completeOnboarding() async {
    await widget.preferences.saveOnboardingCompleted();
    if (mounted) setState(() => _onboardingCompleted = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_onboardingCompleted) {
      return OnboardingScreen(onCompleted: _completeOnboarding);
    }
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        if (auth.status == AuthStatus.initializing) {
          return const _StartupLoading();
        }
        return auth.isLoggedIn ? const MainNavigation() : const LoginScreen();
      },
    );
  }
}

class _StartupLoading extends StatelessWidget {
  const _StartupLoading();
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}
