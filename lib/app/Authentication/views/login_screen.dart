import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reminder_app/app/Authentication/controller/authentication_controller.dart';

import '../../../device_manager/screen_constants.dart';
import '../../../routes/routes.dart';
import '../../../utils/TextStyles.dart';
import '../../../utils/colors/app_colors.dart';
import '../../../utils/common_text_form_field.dart';
import '../../../utils/image_utils/image_utils.dart';
import '../../../utils/text_utils/app_strings.dart';

class LoginScreen extends GetView<AuthenticationController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Obx(()=>
            Container(
            height: Get.height,
            width: Get.width,
            decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(ImageUtils.authenticationBackgroundImage),
                  fit: BoxFit.cover,
                )),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: ScreenConstant.defaultWidthTwenty),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    ImageUtils.splashTop,
                    height: ScreenConstant.screenHeightFourth,
                  ),
                  Container(height: ScreenConstant.defaultHeightFifteen,),
                  Row(
                    children: [
                      Text(controller.isLoginViaMobileNo.value?AppStrings.mobileNumber.tr:AppStrings.email.tr,
                        style: TextStyles.titleBold,
                      ),
                      Spacer(),
                      InkWell(
                        onTap: (){
                          controller.isLoginViaMobileNo.value = !controller.isLoginViaMobileNo.value;
                          controller.phoneControllerLogin.clear();
                          controller.emailControllerLogin.clear();
                        },
                        child: Text(controller.isLoginViaMobileNo.value?AppStrings.loginViaEmail.tr:AppStrings.loginViaMobile.tr,),
                      )
                    ],
                  ),
                  Container(height: ScreenConstant.defaultHeightFifteen,),
                  controller.isLoginViaMobileNo.value?DefaultEditText(
                    type: Type.phone,
                    style: TextStyles.textFieldTextStyleSemiBold,
                    keyboardType: TextInputType.phone,
                    obscureText: true,
                    controller: controller.phoneControllerLogin,
                    hintText: AppStrings.phoneHint.tr,
                  ):DefaultEditText(
                    type: Type.emailFieldWithOutPrefixAndSuffix,
                    style: TextStyles.textFieldTextStyleSemiBold,
                    keyboardType: TextInputType.text,
                    obscureText: true,
                    controller: controller.emailControllerLogin,
                    hintText: AppStrings.emailHint.tr,
                  ),
                  Container(height: ScreenConstant.defaultHeightFifteen,),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(AppStrings.password.tr,
                      style: TextStyles.titleBold,
                    ),
                  ),
                  Container(height: ScreenConstant.defaultHeightFifteen,),
                  DefaultEditText(
                    type: Type.passwordFieldWithOutPrefixAndSuffix,
                    style: TextStyles.textFieldTextStyleSemiBold,
                    keyboardType: TextInputType.text,
                    obscureText: controller.isPasswordHidden.value,
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isPasswordHidden.value ? Icons.visibility_off : Icons.visibility,
                      ), onPressed: () {  controller.isPasswordHidden.value = !controller.isPasswordHidden.value; },),
                    controller: controller.passwordControllerLogin,
                    hintText: AppStrings.passwordHint.tr,
                  ),
                  Container(height: ScreenConstant.defaultHeightFifteen,),
                  Align(alignment: AlignmentGeometry.centerRight,
                    child: InkWell(
                      onTap: (){
                        Get.toNamed(Routes.FORFOTPASSWORD);
                      },
                      child: Text(AppStrings.forgotPassword.tr,style: TextStyles.titleBold,),
                    ),
                  ),
                  Container(height: ScreenConstant.screenHeightEighth,),
                   Obx(()=> controller.isLoadingLogin.value
                          ? const Center(
                        child: CircularProgressIndicator(
                          color: CustomColor.buttonDarkColor,
                        ),
                      )
                          : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CustomColor.buttonDarkColor,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0)),
                          minimumSize: Size(
                              Get.width,
                              ScreenConstant
                                  .defaultHeightForty), //////// HERE
                        ),
                        onPressed: () async{
                          controller.loginUser();
                        },
                        child: Text(
                            AppStrings.submit.tr,
                          style: TextStyles.buttonText,
                        ),
                      ),
                   ),
                  Container(height: ScreenConstant.defaultHeightFifteen,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("${AppStrings.dontHaveAnAccount.tr} ",
                        style: TextStyles.subtitleSmall.copyWith(fontSize: 12),
                      ),
                      InkWell(
                        onTap: (){
                          Get.toNamed(Routes.REGISTRATION);
                        },
                        child: Text(AppStrings.registerNow.tr,
                          style: TextStyles.titleBold.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            ),
        )
      ),
    );
  }
}
