import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/reminder_model.dart';

class HomeController extends GetxController{
  RxBool isLoadingWhileSavingReminder = false.obs;

  RxList<ReminderModel> reminders = <ReminderModel>[].obs;

  final TextEditingController noteController = TextEditingController();

  Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  Rx<TimeOfDay?> selectedTime = Rx<TimeOfDay?>(null);
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String get uid => _auth.currentUser!.uid;
  CollectionReference get _reminderRef =>
      _firestore.collection('users').doc(uid).collection('reminders');

  @override
  void onInit() {
    super.onInit();
    _waitForUserAndListen();
  }


  void _waitForUserAndListen() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user != null) {
        _listenReminders();
      }
    });
  }


  Future<void> pickDate(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(), // 🔥 no past dates
      lastDate: DateTime(2100),
    );

    if (date != null) {
      selectedDate.value = date;
    }
  }

  Future<void> pickTime(BuildContext context) async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      // If selected date is today, prevent past time
      if (selectedDate.value != null) {
        final now = DateTime.now();
        final pickedDateTime = DateTime(
          selectedDate.value!.year,
          selectedDate.value!.month,
          selectedDate.value!.day,
          time.hour,
          time.minute,
        );

        if (pickedDateTime.isBefore(now)) {
          Get.snackbar("Invalid Time", "You cannot select a past time");
          return; // ❌ Don't set time
        }
      }

      selectedTime.value = time; // ✅ Only valid time gets set
    }
  }


  void _listenReminders() {
    _reminderRef.orderBy("dateTime").snapshots().listen((snapshot) {
      reminders.value = snapshot.docs
          .map((doc) =>
          ReminderModel.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }


  Future<void> saveReminder() async {
    if (selectedDate.value == null ||
        selectedTime.value == null ||
        noteController.text.isEmpty) {
      Get.snackbar("Error", "Please select date, time and enter note");
      return;
    }

    final now = DateTime.now();
    final selectedDateTime = DateTime(
      selectedDate.value!.year,
      selectedDate.value!.month,
      selectedDate.value!.day,
      selectedTime.value!.hour,
      selectedTime.value!.minute,
    );

    // Prevent past date-time
    if (selectedDateTime.isBefore(now)) {
      Get.snackbar("Invalid", "You cannot select past time");
      return;
    }
    isLoadingWhileSavingReminder.value = true;
    try {
      await _reminderRef.add({
        "note": noteController.text.trim(),
        "dateTime": Timestamp.fromDate(selectedDateTime),
        "createdAt": FieldValue.serverTimestamp(),
      });

      // Clear fields
      noteController.clear();
      selectedDate.value = null;
      selectedTime.value = null;

      Get.back();
      Get.snackbar("Success", "Reminder added");
      isLoadingWhileSavingReminder.value = false;
    } catch (e) {
      print("Save Reminder Error: $e");
      Get.snackbar("Error", "Failed to save reminder");
    }
  }

  Future<void> deleteReminder(String reminderId) async {
    try {
      await _reminderRef.doc(reminderId).delete();
      Get.snackbar("Deleted", "Reminder removed");
    } catch (e) {
      print("Delete Reminder Error: $e");
      Get.snackbar("Error", "Failed to delete reminder");
    }
  }



}