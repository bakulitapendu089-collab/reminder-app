import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../device_manager/screen_constants.dart';
import '../../../utils/TextStyles.dart';
import '../../../utils/colors/app_colors.dart';
import '../../../utils/common_text_form_field.dart';
import '../../../utils/image_utils/image_utils.dart';
import '../../../utils/text_utils/app_strings.dart';
import '../controller/authentication_controller.dart';

class RegistrationScreen extends GetView<AuthenticationController> {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
                  Container(height: ScreenConstant.screenHeightEighth,),
                  Text(AppStrings.registration.tr,
                    style: TextStyles.titleBold.copyWith(fontSize: 22),
                  ),
                  Container(height: ScreenConstant.screenHeightMinimum,),
                  Image.asset(
                    ImageUtils.splashTop,
                    height: ScreenConstant.screenHeightSeventh,
                  ),
                  Container(height: ScreenConstant.defaultHeightFifteen,),
              Align(alignment: AlignmentGeometry.centerLeft,child: Text(AppStrings.name.tr,style: TextStyles.titleBold.copyWith(fontSize: 14),)),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  DefaultEditText(
                    type: Type.normal,
                    style:
                    TextStyles.textFieldTextStyleSemiBold,
                    controller:
                    controller.fullNameControllerRegistration,
                    hintText: AppStrings.name.tr
                  ),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(AppStrings.email.tr,
                      style: TextStyles.titleBold,
                    ),
                  ),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  DefaultEditText(
                      type: Type.normal,
                      style:
                      TextStyles.textFieldTextStyleSemiBold,
                      controller:
                      controller.emailControllerRegistration,
                      hintText: AppStrings.emailHint.tr
                  ),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(AppStrings.mobileNumber.tr,
                      style: TextStyles.titleBold,
                    ),
                  ),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  DefaultEditText(
                      type: Type.phone,
                      style:
                      TextStyles.textFieldTextStyleSemiBold,
                      controller:
                      controller.phoneControllerRegistration,
                      hintText: AppStrings.phoneHint.tr
                  ),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(AppStrings.password.tr,
                      style: TextStyles.titleBold,
                    ),
                  ),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  DefaultEditText(
                      type: Type.passwordFieldWithOutPrefixAndSuffix,
                      style:
                      TextStyles.textFieldTextStyleSemiBold,
                    obscureText: controller.isPasswordHiddenRegistration.value,
                      controller:
                      controller.passwordControllerRegistration,
                      hintText: AppStrings.passwordHint.tr,
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isPasswordHiddenRegistration.value ? Icons.visibility_off : Icons.visibility,
                      ), onPressed: () {  controller.isPasswordHiddenRegistration.value = !controller.isPasswordHiddenRegistration.value; },),
                  ),
                  Container(height: ScreenConstant.defaultHeightTen,),
                  Obx(()=> controller.isLoadingRegistration.value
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
                        controller.registerUser();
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
                      Text("${AppStrings.alreadyHaveAnAccount.tr} ",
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
    );
  }
}
