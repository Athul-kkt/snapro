import 'dart:html' as html;
import 'file_download_service.dart';

class FileDownloadServiceImplementation implements FileDownloadService {
  @override
  void download(String url, {String? filename}) {
    final anchor = html.AnchorElement(href: url);
    if (filename != null) {
      anchor.download = filename;
    }
    anchor.click();
  }
}
