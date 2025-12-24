import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapro/model/event.dart';

class Photographer {
  String? id;
  String? name;
  String? email;
  String? phone;
  String? instagramId;
  List<Event>? events = [];
  String? youtubeLink;
  String? location;
  String? profilePicture;
  String? bio;

  Photographer({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.instagramId,
    this.youtubeLink,
    this.location,
    this.events,
    this.profilePicture,
    this.bio,
  });

  // Factory method to create a Photographer from a map
  factory Photographer.fromMap(Map<String, dynamic> data) {
    return Photographer(
      id: data['id'],
      name: data['name'],
      email: data['email'],
      phone: data['phone'],
      instagramId: data['instagramId'],
      youtubeLink: data['youtubeLink'],
      location: data['location'],
      profilePicture: data['profilePicture'],
      bio: data['bio'],
    );
  }

  // Method to convert a Photographer to a map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profilePicture': profilePicture,
      'events': {},
      'bio': bio,
      'instagramId': instagramId,
      'youtubeLink': youtubeLink,
      'location': location,
    };
  }

  // Factory method to create a Photographer from a Firestore document snapshot
  factory Photographer.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Document data was null for document ID: ${doc.id}');
    }

    List<Event> _events = [];
    if (data['events'] != null) {
      Map<dynamic, dynamic> rawEvents = data['events'];
      rawEvents.forEach((key, value) {
        _events.add(Event.fromMap(value));
      });
    }

    return Photographer(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      instagramId: data['instagramId'] ?? '',
      youtubeLink: data['youtubeLink'] ?? '',
      location: data['location'] ?? '',
      events: _events.isNotEmpty ? _events : null,
      profilePicture: data['profilePicture'] ?? '',
      bio: data['bio'] ?? '',
    );
  }
}
