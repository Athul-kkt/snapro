import 'package:cloud_firestore/cloud_firestore.dart';

class Booking {
  String? id; // Firestore document ID
  String name;
  String mobile;
  String eventName;
  String eventDate;
  String? startTime;
  String? endTime;
  String? createdOn;
  bool? confirmed;

  Booking(
      {this.id,
      required this.name,
      required this.mobile,
      required this.eventName,
      required this.eventDate,
      this.startTime,
      this.endTime,
      this.createdOn,
      this.confirmed});

  // Factory method to create a Booking object from a Firestore document snapshot
  factory Booking.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Document data was null for document ID: ${doc.id}');
    }

    return Booking(
        id: doc.id,
        name: data['name'] ?? '',
        mobile: data['mobile'] ?? '',
        eventName: data['event name'] ?? '',
        eventDate: data['event date'],
        startTime: data['start time'],
        endTime: data['end time'],
        createdOn: data['createdOn'],
        confirmed: data['confirmed'] ?? false);
  }

  // Method to convert Booking object to a map that can be stored in Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'mobile': mobile,
      'event name': eventName,
      'event date': eventDate,
      'start time': startTime,
      'end time': endTime,
      'createdOn': createdOn,
      'confirmed': confirmed
    };
  }
}
