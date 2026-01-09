import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:month_year_picker/month_year_picker.dart';
import 'package:reminder_app/routes/app_pages.dart';

import 'firebase_options.dart';
import 'language/LocalizationService.dart';
import 'utils/store/HiveStore.dart';

void main() async {
  // SettingsService settingsService = Get.put(SettingsService());
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await HiveStore().initBox();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    GetMaterialApp(
      translations: LocalizationService(),
      supportedLocales: LocalizationService.locales,
      locale: LocalizationService.locale,
      fallbackLocale: LocalizationService.fallbackLocale,
      defaultTransition: Transition.cupertino,
      debugShowCheckedModeBanner: false,
      initialRoute:Theme1AppPages.INITIAL,
      getPages: Theme1AppPages.routes,
      localizationsDelegates: [
        MonthYearPickerLocalizations.delegate,
      ],
      // themeMode: settingsService.getThemeMode(),
      // theme: settingsService.getLightTheme(),
      // darkTheme: settingsService.getDarkTheme(),
    ),
  );
}