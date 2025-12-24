// import 'package:cloud_firestore/cloud_firestore.dart';

// class Event {
//   String id; // Firestore document ID
//   bool active;
//   int activeDays;
//   String createdBy;
//   Map<String, String> photoLinks;
//   Timestamp createdOn;
//   Timestamp updatedOn;
//   String updatedBy;

//   Event({
//     required this.id,
//     required this.active,
//     required this.activeDays,
//     required this.createdBy,
//     required this.photoLinks,
//     required this.createdOn,
//     required this.updatedOn,
//     required this.updatedBy,
//   });

//   // Factory method to create an Event object from a Firestore document snapshot
//   factory Event.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

//     if (data == null) {
//       throw Exception('Document data was null for document ID: ${doc.id}');
//     }

//     // Convert photo links to Map<String, String>
//     Map<String, String> photos = {};
//     if (data['photo links'] != null) {
//       Map<dynamic, dynamic> rawPhotos = data['photo links'];
//       rawPhotos.forEach((key, value) {
//         photos[key.toString()] = value.toString();
//       });
//     }

//     return Event(
//       id: doc.id,
//       active: data['active'] ?? false,
//       activeDays: data['active days'] ?? 0,
//       createdBy: data['created by'] ?? '',
//       photoLinks: photos,
//       createdOn: data['created on'] ?? Timestamp.now(),
//       updatedOn: data['updated on'] ?? Timestamp.now(),
//       updatedBy: data['updated by'] ?? '',
//     );
//   }

//   // Method to convert Event object to a map that can be stored in Firestore
//   Map<String, dynamic> toMap() {
//     return {
//       'active': active,
//       'active days': activeDays,
//       'created by': createdBy,
//       'photo links': photoLinks,
//       'created on': createdOn,
//       'updated on': updatedOn,
//       'updated by': updatedBy,
//     };
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapro/model/event_type.dart';
import 'package:snapro/model/status.dart';

class Event {
  String? id; // Firestore document ID
  String name;
  String number;
  String? eventDate;
  String? amount;
  Status status;
  EventType? eventType;
  String requirement;
  String? notes;
  String? location;
  String? albumStatus;
  String? folderLink;
  bool? active;
  int? activeDays;
  String createdBy;
  Map<String, String>? photoLinks;
  Map<String, String>? videoLinks; // Map for video titles and URLs
  Timestamp? createdOn;
  Timestamp? updatedOn;
  String updatedBy;

  Event({
    this.id,
    required this.name,
    required this.number,
    this.eventDate,
    this.amount,
    required this.status,
    required this.requirement,
    this.notes,
    this.eventType,
    this.location,
    this.albumStatus,
    this.folderLink,
    required this.active,
    this.activeDays,
    required this.createdBy,
    this.photoLinks,
    this.videoLinks,
    required this.createdOn,
    required this.updatedOn,
    required this.updatedBy,
  });

  Event.withDateOnly(DateTime date)
    : id = null,
      name = 'Untitled Event',
      number = '0000',
      eventDate = date.toString(),
      amount = '',
      status = Status.enquiry,
      requirement = 'None',
      notes = null,
      eventType = null,
      location = null,
      albumStatus = null,
      folderLink = null,
      active = true,
      activeDays = null,
      createdBy = 'System',
      photoLinks = {},
      videoLinks = {},
      createdOn = Timestamp.now(),
      updatedOn = Timestamp.now(),
      updatedBy = 'System';

  // Factory method to create an Event object from a Firestore document snapshot
  factory Event.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Document data was null for document ID: ${doc.id}');
    }

    // Convert photo links to Map<String, String>
    Map<String, String> photos = {};
    if (data['photo links'] != null) {
      Map<dynamic, dynamic> rawPhotos = data['photo links'];
      rawPhotos.forEach((key, value) {
        photos[key.toString()] = value.toString();
      });
    }

    // Convert video links to Map<String, String>
    Map<String, String> videos = {};
    if (data['video links'] != null) {
      Map<dynamic, dynamic> rawVideos = data['video links'];
      rawVideos.forEach((key, value) {
        videos[key.toString()] = value.toString();
      });
    }

    return Event(
      id: doc.id,
      name: data['name'] ?? '',
      number: data['number'] ?? '',
      eventDate: data['event date'],
      amount: data['amount'],
      status: statusFromString(data['status'] ?? 'enquiry'),
      requirement: data['requirement'] ?? '',
      notes: data['notes'],
      location: data['location'],
      albumStatus: data['album status'],
      folderLink: data['folder link'],
      eventType: eventTypeFromString(data['event type'] ?? 'Wedding'),
      active: data['active'] ?? false,
      activeDays: data['active days'] ?? 0,
      createdBy: data['created by'] ?? '',
      photoLinks: photos,
      videoLinks: videos,
      createdOn: data['created on'] ?? Timestamp.now(),
      updatedOn: data['updated on'] ?? Timestamp.now(),
      updatedBy: data['updated by'] ?? '',
    );
  }

  factory Event.fromMap(Map<String, dynamic> data) {
    return Event(
      name: data['name'] ?? '',
      number: data['number'] ?? '',
      eventDate: (data['event date'] is Timestamp)
          ? (data['event date'] as Timestamp).toDate()
          : data['event date'],
      amount: (data['amount'] is num) ? data['amount'] : '0.0',
      status: statusFromString(data['status'] ?? 'enquiry'),
      requirement: data['requirement'] ?? '',
      notes: data['notes'] ?? '',
      location: data['location'] ?? '',
      albumStatus: data['album status'] ?? '',
      folderLink: data['folder link'] ?? '',
      eventType: eventTypeFromString(data['event type'] ?? 'Wedding'),
      active: data['active'] ?? false,
      activeDays: data['active days'] != null ? data['active days'] : 0,
      createdBy: data['created by'] ?? '',
      photoLinks: data['photo links'] != null
          ? Map<String, String>.from(data['photo links'])
          : {},
      videoLinks: data['video links'] != null
          ? Map<String, String>.from(data['video links'])
          : {},
      createdOn: (data['created on'] is Timestamp)
          ? (data['created on'] as Timestamp)
          : Timestamp.now(),
      updatedOn: (data['updated on'] is Timestamp)
          ? (data['updated on'] as Timestamp)
          : Timestamp.now(),
      updatedBy: data['updated by'] ?? '',
    );
  }
  // Method to convert Event object to a map that can be stored in Firestore
  Map<String, dynamic> toMap() {
    return {
      'active': active,
      'name': name,
      'number': number,
      'event date': eventDate,
      'amount': amount,
      'status': status.name,
      'requirement': requirement,
      'notes': notes,
      'location': location,
      'album status': albumStatus,
      'event type': eventType?.name ?? 'Wedding',
      'folder link': folderLink,
      'active days': activeDays,
      'created by': createdBy,
      'photo links': photoLinks,
      'video links': videoLinks,
      'created on': createdOn,
      'updated on': updatedOn,
      'updated by': updatedBy,
    };
  }
}
