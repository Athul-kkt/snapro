import 'package:cloud_firestore/cloud_firestore.dart';

class Assistant {
  String? id;
  String? name;
  String? email;
  String? phoneNumber;
  String? location;
  String? instagramId;
  String? profilePictureUrl;

  Assistant({
    this.id,
    this.name,
    this.email,
    this.phoneNumber,
    this.location,
    this.instagramId,
    this.profilePictureUrl,
  });

   factory Assistant.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Document data was null for document ID: ${doc.id}');
    }

    return Assistant(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      instagramId: data['instagramId'] ?? '',
      location: data['location'] ?? '',
      profilePictureUrl: data['profilePictureUrl'] ?? '',
    );
  }
}