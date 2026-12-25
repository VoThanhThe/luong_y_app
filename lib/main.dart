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
import 'core/di/injector.dart';
import 'core/localization/l10n_extension.dart';
import 'core/router/app_router.dart';
import 'core/storage/app_preferences.dart';
import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/home/providers/home_provider.dart';
import 'features/profile/providers/profile_provider.dart';
import 'shared/cubit/locale_cubit.dart';

void main() async {
  Logger.level = kReleaseMode ? Level.off : Level.debug;
  final binding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: binding);
  configureDependencies(
    preferences: AppPreferences(await SharedPreferences.getInstance()),
    authRepository: AuthRepositoryImpl(
      AuthRemoteDataSource(http.Client()),
      AuthLocalDataSource(const FlutterSecureStorage()),
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _auth = sl<AuthProvider>();
  late final _router = createAppRouter(auth: _auth, preferences: sl());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => FlutterNativeSplash.remove(),
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _auth.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => HomeProvider()),
      ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ChangeNotifierProvider.value(value: _auth),
      BlocProvider(create: (_) => sl<LocaleCubit>()),
    ],
    child: BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => context.l10n.appName,
        locale: locale,
        theme: ThemeData(
          fontFamily: 'NotoSans',
          scaffoldBackgroundColor: AppColors.whiteColor,
          primarySwatch: Colors.blue,
          textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 16, color: AppColors.blackColor)),
          textSelectionTheme: TextSelectionThemeData(
            selectionColor: AppColors.primaryColor.withValues(alpha: 0.5),
            cursorColor: AppColors.primaryColor,
          ),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: _router,
      ),
    ),
  );
}
