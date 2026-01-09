import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../device_manager/screen_constants.dart';
import '../../../routes/routes.dart';
import '../../../utils/TextStyles.dart';
import '../../../utils/colors/app_colors.dart';
import '../../../utils/common_text_form_field.dart';
import '../../../utils/image_utils/image_utils.dart';
import '../../../utils/text_utils/app_strings.dart';
import '../controller/authentication_controller.dart';

class ForgotPasswordScreen extends GetView<AuthenticationController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Obx(()=>Container(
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
                  //mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(height: ScreenConstant.screenHeightEighth,),
                    Text(AppStrings.forgotPassword.tr,
                      style: TextStyles.titleBold.copyWith(fontSize: 22),
                    ),
                    Container(height: ScreenConstant.screenHeightTwelve,),
                    Image.asset(
                      ImageUtils.splashTop,
                      height: ScreenConstant.screenHeightSeventh,
                    ),
                    Container(height: ScreenConstant.defaultHeightFifteen,),
                    Row(
                      children: [
                        Text(controller.isLoginViaMobileNoForgotPassword.value?AppStrings.mobileNumber.tr:AppStrings.email.tr,
                          style: TextStyles.titleBold,
                        ),
                        Spacer(),
                        InkWell(
                          onTap: (){
                            controller.isLoginViaMobileNoForgotPassword.value = !controller.isLoginViaMobileNoForgotPassword.value;
                            controller.phoneControllerForgotPassword.clear();
                            controller.emailControllerForgotPassword.clear();
                          },
                          child: Text(controller.isLoginViaMobileNoForgotPassword.value?AppStrings.loginViaEmail.tr:AppStrings.loginViaMobile.tr,),
                        )
                      ],
                    ),
                    Container(height: ScreenConstant.defaultHeightFifteen,),
                    controller.isLoginViaMobileNoForgotPassword.value?DefaultEditText(
                      type: Type.phone,
                      style: TextStyles.textFieldTextStyleSemiBold,
                      keyboardType: TextInputType.phone,
                      obscureText: true,
                      controller: controller.phoneControllerForgotPassword,
                      hintText: AppStrings.phoneHint.tr,
                    ):DefaultEditText(
                      type: Type.emailFieldWithOutPrefixAndSuffix,
                      style: TextStyles.textFieldTextStyleSemiBold,
                      keyboardType: TextInputType.text,
                      obscureText: true,
                      controller: controller.emailControllerForgotPassword,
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
                      controller: controller.passwordControllerForgotPassword,
                      hintText: AppStrings.passwordHint.tr,
                    ),
                    Container(height: ScreenConstant.defaultHeightFifteen,),
                    Row(
                      children: [
                        Text(AppStrings.confirmPassword.tr,
                          style: TextStyles.titleBold,
                        ),
                        Spacer(),
                        controller.confirmPasswordError.value == false?Offstage():Text(
                          "Password not matched",
                          style: const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ],
                    ),
                    Container(height: ScreenConstant.defaultHeightFifteen,),
                    DefaultEditText(
                      type: Type.passwordFieldWithOutPrefixAndSuffix,
                      style: TextStyles.textFieldTextStyleSemiBold,
                      keyboardType: TextInputType.text,
                      obscureText: controller.isPasswordHiddenForGotPassword.value,
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordHiddenForGotPassword.value ? Icons.visibility_off : Icons.visibility,
                        ), onPressed: () {  controller.isPasswordHiddenForGotPassword.value = !controller.isPasswordHiddenForGotPassword.value; },),
                      controller: controller.newPasswordControllerForgotPassword,
                      hintText: AppStrings.passwordHint.tr,
                      // onChanged: (value) {
                      //   controller.checkPasswordMatch(value);
                      // },
                    ),
                    Container(height: ScreenConstant.defaultHeightFifteen,),
                    Obx(()=> controller.isLoadingForgotPassword.value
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
                          controller.forgotPassword();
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
                        Text("${AppStrings.rememberPassword.tr} ",
                          style: TextStyles.subtitleSmall.copyWith(fontSize: 12),
                        ),
                        InkWell(
                          onTap: (){
                            Get.back();
                          },
                          child: Text(AppStrings.login.tr,
                            style: TextStyles.titleBold.copyWith(fontSize: 13),
                          ),
                        ),
                      ],
                    )
                  ]))),
      ),
    ));
  }
}
