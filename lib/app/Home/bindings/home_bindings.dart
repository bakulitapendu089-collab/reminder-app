import 'package:get/get.dart';
import 'package:reminder_app/app/Authentication/controller/authentication_controller.dart';
import 'package:reminder_app/app/Home/controller/home_controller.dart';

class HomeBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> HomeController());
    Get.lazyPut(()=> AuthenticationController());
    // TODO: implement dependencies
  }
}