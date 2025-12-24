import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:snapro/constents/system.dart';
import 'dart:convert';

import 'package:snapro/model/drive_item.dart';
import 'package:snapro/services/file_download_service.dart';

Future<List<DriveItem>> fetchDriveContents(String folderId) async {
  List<DriveItem> driveItems = [];
  final url = Uri.parse(
    'https://www.googleapis.com/drive/v3/files?q=\'$folderId\' in parents&key=$apiKey&fields=files(id,name,mimeType)',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    for (var file in data['files']) {
      driveItems.add(DriveItem.fromJson(file));
    }
  } else {
    debugPrint("❌ Failed to fetch: ${response.statusCode}");
  }
  return driveItems;
}

download(url) {
  getFileDownloadService().download(url);
}
