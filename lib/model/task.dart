import 'package:cloud_firestore/cloud_firestore.dart';

class Tasks {
  String? taskid;
  String userName;
  String eventType;
  String eventName;
  String eventDate;
  String eventTime;
  String eventLocation;

  Tasks(
      {this.taskid,
      required this.userName,
      required this.eventType,
      required this.eventName,
      required this.eventDate,
      required this.eventTime,
      required this.eventLocation});

  // Factory method to create an Tasks object from a Firestore document snapshot
  factory Tasks.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Document data was null for document ID: ${doc.id}');
    }

    return Tasks(
      taskid: doc.id,
      userName: data['userName'] ?? false,
      eventType: data['eventType'],
      eventName: data['eventName'],
      eventDate: data['eventDate'],
      eventTime: data['eventTime'],
      eventLocation: data['eventLocation'],
    );
  }

  // Method to convert Tasks object to a map that can be stored in Firestore
  Map<String, dynamic> toMap() {
    return {
      'userName': userName,
      'eventType': eventType,
      'eventName': eventName,
      'eventDate': eventDate,
      'eventTime': eventTime,
      'eventLocation': eventLocation
    };
  }
}
