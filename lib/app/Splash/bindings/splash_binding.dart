import 'package:get/get.dart';
import 'package:reminder_app/app/Authentication/controller/authentication_controller.dart';
import 'package:reminder_app/app/Splash/controller/splash_controller.dart';

class SplashBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> SplashController());
    Get.lazyPut(()=> AuthenticationController());
  }
}