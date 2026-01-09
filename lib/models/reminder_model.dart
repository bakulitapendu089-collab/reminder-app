import 'package:cloud_firestore/cloud_firestore.dart';

class ReminderModel {
  final String id;
  final String note;
  final DateTime dateTime;

  ReminderModel({
    required this.id,
    required this.note,
    required this.dateTime,
  });

  factory ReminderModel.fromMap(String id, Map<String, dynamic> data) {
    return ReminderModel(
      id: id,
      note: data['note'],
      dateTime: (data['dateTime'] as Timestamp).toDate(),
    );
  }
}
