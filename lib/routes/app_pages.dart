import 'package:get/get.dart';
import 'package:reminder_app/app/Authentication/bindings/authentication_binding.dart';
import 'package:reminder_app/app/Authentication/views/forgot_password_screen.dart';
import 'package:reminder_app/app/Authentication/views/login_screen.dart';
import 'package:reminder_app/app/Authentication/views/registration_screen.dart';
import 'package:reminder_app/app/Home/bindings/home_bindings.dart';
import 'package:reminder_app/app/Home/views/home_screen.dart';
import 'package:reminder_app/app/Splash/bindings/splash_binding.dart';
import 'package:reminder_app/app/Splash/views/splash_screen.dart';
import 'package:reminder_app/routes/routes.dart';

class Theme1AppPages {
  static const INITIAL = Routes.ROOT;

  static final routes = [
    GetPage(
        name: Routes.ROOT,
        page: () => SplashScreen(),
      binding: SplashBinding()
    ),
    GetPage(
        name: Routes.LOGIN,
        page: () => LoginScreen(),
        binding: AuthenticationBinding()
    ),
    GetPage(
        name: Routes.FORFOTPASSWORD,
        page: () => ForgotPasswordScreen(),
        binding: AuthenticationBinding()
    ),
    GetPage(
        name: Routes.REGISTRATION,
        page: () => RegistrationScreen(),
        binding: AuthenticationBinding()
    ),
    GetPage(
        name: Routes.HOME,
        page: () => HomeScreen(),
        binding: HomeBindings()
    ),
  ];
}