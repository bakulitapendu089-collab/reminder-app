import 'dart:async';
import 'package:get/get.dart';
import 'package:reminder_app/app/Authentication/controller/authentication_controller.dart';

import '../../../routes/routes.dart';


class SplashController extends GetxController{
  RxBool? casual = true.obs;

    void onInit() {
      super.onInit();
      _checkLoginStatus();
    }

  void _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    final authController = Get.find<AuthenticationController>();

    if (authController.checkLoginStatus) {
      authController.setLoggedIn();
      Get.offAllNamed(Routes.HOME);
    } else {
      authController.setLoggedOut();
      Get.offAllNamed(Routes.LOGIN);
    }
  }

}