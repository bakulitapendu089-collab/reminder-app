import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reminder_app/app/Home/controller/home_controller.dart';
import 'package:reminder_app/device_manager/screen_constants.dart';
import 'package:reminder_app/utils/text_utils/app_strings.dart';

import 'TextStyles.dart';
import 'common_text_form_field.dart';

void openReminderBottomSheet({
  required BuildContext context,
  required TextEditingController noteController,
  required Rx<DateTime?> selectedDate,
  required Rx<TimeOfDay?> selectedTime,
  required VoidCallback onPickDate,
  required VoidCallback onPickTime,
  required VoidCallback onSave,
}) {
  Get.bottomSheet(
    Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Wrap(
        children: [
          Text(
            "Add Reminder",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Container(height: ScreenConstant.defaultHeightFifteen),

          DefaultEditText(
            type: Type.normal,
            style: TextStyles.textFieldTextStyleSemiBold,
            keyboardType: TextInputType.phone,
            obscureText: true,
            controller: noteController,
            hintText: "Note",
          ),

          SizedBox(height: 12),

          /// DATE
          Obx(() => ListTile(
            title: Text(
              selectedDate.value == null
                  ? "Select Date"
                  : selectedDate.value!
                  .toLocal()
                  .toString()
                  .split(' ')[0],
            ),
            trailing: Icon(Icons.calendar_today),
            onTap: onPickDate,
          )),

          /// TIME
          Obx(() => ListTile(
            title: Text(
              selectedTime.value == null
                  ? "Select Time"
                  : selectedTime.value!.format(context),
            ),
            trailing: Icon(Icons.access_time),
            onTap: onPickTime,
          )),

          SizedBox(height: 12),

          Obx(()=>Get.find<HomeController>().isLoadingWhileSavingReminder.value?Center(child: CircularProgressIndicator(),): SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onSave,
                child: Text("Save Reminder"),
              ),
            ),
          ),
        ],
      ),
    ),
    isScrollControlled: true,
  );
}

