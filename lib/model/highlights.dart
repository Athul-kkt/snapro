import 'package:cloud_firestore/cloud_firestore.dart';

class Highlight {
  String id; // Firestore document ID
  bool active;
  int activeDays;
  String createdBy;
  Map<String, String> photoLinks;
  Map<String, String> videoLinks; // Map for video titles and URLs
  Timestamp? createdOn;
  Timestamp? updatedOn;
  String updatedBy;

  Highlight({
    required this.id,
    required this.active,
    required this.activeDays,
    required this.createdBy,
    required this.photoLinks,
    required this.videoLinks,
    required this.createdOn,
    required this.updatedOn,
    required this.updatedBy,
  });

  // Factory method to create an Highlight object from a Firestore document snapshot
  factory Highlight.fromFirestore(DocumentSnapshot doc) {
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

    return Highlight(
      id: doc.id,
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

  // Method to convert Highlight object to a map that can be stored in Firestore
  Map<String, dynamic> toMap() {
    return {
      'active': active,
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
