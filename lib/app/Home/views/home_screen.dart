import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:reminder_app/app/Authentication/controller/authentication_controller.dart';
import 'package:reminder_app/app/Home/controller/home_controller.dart';
import 'package:reminder_app/utils/text_utils/app_strings.dart';

import '../../../common/widgets/dialogForLogout.dart';
import '../../../device_manager/screen_constants.dart';
import '../../../utils/TextStyles.dart';
import '../../../utils/image_utils/image_utils.dart';
import '../../../utils/reminder_dialog.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(AppStrings.reminderHome.tr, style: TextStyles.headingBold),
        actions: [
          IconButton(
            onPressed: () {
              Get.find<AuthenticationController>().isLogoutButtonPressed.value = false;
              showAlertDialogForLogOut(onConfirmPressed: Get.find<AuthenticationController>().logoutUser);
            },
            icon: Icon(Icons.menu),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.isLoadingWhileSavingReminder.value = false;
          openReminderBottomSheet(
            context: context,
            noteController: controller.noteController,
            selectedDate: controller.selectedDate,
            selectedTime: controller.selectedTime,
            onPickDate: () => controller.pickDate(context),
            onPickTime: () => controller.pickTime(context),
            onSave: controller.saveReminder,
          );
        },
        child: Icon(Icons.add),
      ),
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageUtils.authenticationBackgroundImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenConstant.defaultWidthTwenty,
          ),
          child: Obx(() {
            if (controller.reminders.isEmpty) {
              return Center(child: Text("No reminders yet"));
            }

            return ListView.builder(
              itemCount: controller.reminders.length,
              itemBuilder: (context, index) {
                final reminder = controller.reminders[index];

                return Card(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: ScreenConstant.defaultWidthTen, vertical: ScreenConstant.defaultHeightFifteen),
                    child: Row(children: [
                      Expanded(
                        flex: 8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          Text("Title: ${reminder.note}", style: TextStyles.subtitleSmall,),
                            Text(
                              "Date: ${DateFormat('dd MMM yyyy').format(reminder.dateTime)}",
                              style: TextStyles.subtitleSmall.copyWith(fontSize: 12),
                            ),

                            // ⏰ Time
                            Text(
                              "Time: ${DateFormat('HH:mm').format(reminder.dateTime)}",
                              style: TextStyles.subtitleSmall.copyWith(fontSize: 12),
                            ),
                        ],),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          controller.deleteReminder(reminder.id);
                        },
                      ),
                    ],),
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
