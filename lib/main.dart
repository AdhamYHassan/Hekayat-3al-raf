import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:hekayat_3al_raf/core/di/dependency_injection.dart';
import 'package:hekayat_3al_raf/core/helpers/shared_prefs_helper.dart';
import 'package:hekayat_3al_raf/core/models/country_phone_info.dart';
import 'package:hekayat_3al_raf/core/routing/app_router.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart'; // Uncomment when Firebase is configured

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize JustAudioBackground for lockscreen and notification media controls
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.hekayat.audio.channel',
    androidNotificationChannelName: 'حكايات على الرف - تشغيل الصوت',
    androidNotificationOngoing: true,
    androidStopForegroundOnPause: true,
  );

  // 2. EasyLocalization setup
  await EasyLocalization.ensureInitialized();

  // 3. Local Storage setup
  await SharedPrefsHelper.init();

  // 4. Determine initial locale (Defaults to 'ar' for first install, or user's saved choice)
  final savedLocaleCode = SharedPrefsHelper.getLocaleCode();
  CountryPhoneInfo.hydrateFromCache(savedLocaleCode);

  // 5. Force Global Portrait Orientation by default & White Status Bar icons
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

  // 6. Dependency Injection (Service Locator)
  setupDependencyInjection();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      startLocale: Locale(savedLocaleCode),
      fallbackLocale: const Locale('ar'),
      saveLocale: true,
      useOnlyLangCode: true,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ScreenUtil Init (Mobile Standard: 375x812)
    return LayoutBuilder(
      builder: (context, constraints) {
        const double tabletScaleFactor = 1.5;
        final bool isTablet = constraints.maxWidth >= 600;
        final Size designSize = isTablet
            ? Size(
                constraints.maxWidth / tabletScaleFactor,
                constraints.maxHeight / tabletScaleFactor,
              )
            : const Size(375, 812);
        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              key: ValueKey(context.locale.languageCode),
              debugShowCheckedModeBanner: false,
              title: 'Hekayat 3al Raf',

              // Localization
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,

              theme: ThemeData(
                useMaterial3: true,
                // fontFamily: 'Cairo',
                colorScheme: const ColorScheme.dark(
                  brightness: Brightness.dark,
                  surface: Color(0xFF220610),
                ),
                appBarTheme: const AppBarTheme(
                  systemOverlayStyle: SystemUiOverlayStyle.light,
                ),
              ),

              routerConfig: AppRouter.router,
            );
          },
        );
      },
    );
  }
}
