import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/Authentication/controller/authentication_controller.dart';
import '../../app/Home/controller/home_controller.dart';
import '../../device_manager/screen_constants.dart';
import '../../routes/routes.dart';
import '../../utils/TextStyles.dart';
import '../../utils/colors/app_colors.dart';
import '../../utils/image_utils/image_utils.dart';
import '../../utils/store/HiveStore.dart';
import '../../utils/text_utils/app_strings.dart';

void showAlertDialogForLogOut(
{
required
VoidCallback
onConfirmPressed}) {
  Get.dialog(
    barrierDismissible: false,
    AlertDialog(
      insetPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20.0))),
      content: Builder(
        builder: (context) {
          return Container(
            height: ScreenConstant.screenHeightThirdAndHalf,
            width: MediaQuery.of(context).size.width - 80,
            padding: EdgeInsets.symmetric(
                horizontal: ScreenConstant.defaultWidthThirty),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ImageUtils.deleteIcon,
                  color: Colors.red,
                  height: ScreenConstant.defaultHeightFifty,
                  width: ScreenConstant.defaultWidthFifty,
                ),
                Container(
                  height: ScreenConstant.defaultHeightFifteen,
                ),
                Text(
                  AppStrings.logout,
                  style: TextStyles.homeTabSecondCardSubTitleStyleBold
                      .copyWith(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                Text(
                  AppStrings.areYouSure,
                  style: TextStyles.homeTabSecondCardSubTitleStyleBold
                      .copyWith(fontSize: 18, fontWeight: FontWeight.w400),
                  textAlign: TextAlign.center,
                ),
                Container(
                  height: ScreenConstant.defaultHeightTen,
                ),
                Row(
                  children: [
                    Expanded(
                        flex: 5,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CustomColor.white,
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0)),
                          ),
                          child: Text(AppStrings.cancel.tr),
                          onPressed: () {
                            Get.back();
                          },
                        )),
                    Container(
                      width: ScreenConstant.defaultWidthTen,
                    ),
                    Obx(()=>Get.find<AuthenticationController>().isLogoutButtonPressed.value
                        ? Expanded(
                      flex: 5,
                          child: const Center(
                                                child: CircularProgressIndicator(
                          color: CustomColor.buttonDarkColor,
                                                ),
                                              ),
                        )
                        :  Expanded(
                          flex: 5,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: CustomColor.buttonDarkColor,
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0)),
                            ),
                            onPressed: onConfirmPressed,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                AppStrings.confirm.tr,
                                style: TextStyles.buttonText,
                              ),
                            )
                          )),
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    ),
  );
}
