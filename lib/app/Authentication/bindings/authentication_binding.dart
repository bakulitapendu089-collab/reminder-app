import 'package:get/get.dart';
import 'package:reminder_app/app/Authentication/controller/authentication_controller.dart';

class AuthenticationBinding extends Bindings{
  @override
  void dependencies(){
    Get.lazyPut(()=> AuthenticationController());


  }
}