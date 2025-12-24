class DriveItem {
  final String id;
  final String name;
  final String mimeType;

  DriveItem({
    required this.id,
    required this.name,
    required this.mimeType,
  });

  factory DriveItem.fromJson(Map<String, dynamic> json) {
    return DriveItem(
      id: json['id'],
      name: json['name'],
      mimeType: json['mimeType'],
    );
  }
}
extension DriveItemExtension on DriveItem {
  String get displayName {
    return name.isNotEmpty ? name : 'Unnamed Item';
  }

  bool get isFolder {
    return mimeType == 'application/vnd.google-apps.folder';
  }

  bool get isFile {
    return mimeType != 'application/vnd.google-apps.folder';
  }
  bool get isImage {
    return mimeType.startsWith('image/');
  }
  bool get isVideo {
    return mimeType.startsWith('video/');
  }
  bool get isDocument {
    return mimeType.startsWith('application/');
  } 
}
