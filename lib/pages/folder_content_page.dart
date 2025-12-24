import 'package:flutter/material.dart';
import 'package:snapro/model/drive_item.dart';

class FolderContentPage extends StatelessWidget {
  const FolderContentPage({
    super.key,
    required this.items,
    required this.folderName,
  });
  final List<DriveItem> items;
  final String folderName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(folderName)),
      body: Center(
        child: Text(
          'This is the folder content page.',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
