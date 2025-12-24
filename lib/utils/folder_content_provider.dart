import 'package:flutter/foundation.dart';
import 'package:snapro/model/drive_item.dart';

class FolderContentProvider extends ChangeNotifier {
  final List<DriveItem> _folderContents = [];

  List<DriveItem> get folderContents => _folderContents;

  void addContent(DriveItem content) {
    _folderContents.add(content);
    notifyListeners();
  }

  void clearContents() {
    _folderContents.clear();
    notifyListeners();
  }
}
