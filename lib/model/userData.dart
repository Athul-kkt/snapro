import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapro/model/user_type.dart';

class UserData {
  String userid; // Firestore document ID
  String name;
  String eventId;
  String eventDate;
  String? contactNumber;
  String? email;
  UserType userType; // Default user type

  UserData({
    required this.userid,
    required this.name,
    required this.eventId,
    required this.eventDate,
    this.contactNumber,
    this.email,
    this.userType = UserType.client,
  });

  // Factory method to create an UserData object from a Firestore document snapshot
  factory UserData.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Document data was null for document ID: ${doc.id}');
    }

    return UserData(
      userid: doc.id,
      name: data['name'] ?? false,
      eventId: data['eventId'],
      eventDate: data['eventDate'],
      contactNumber: data['contact'],
      email: data['email'],
    );
  }

  // Method to convert UserData object to a map that can be stored in Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userid,
      'name': name,
      'eventId': eventId,
      'eventDate': eventDate,
    };
  }
}
