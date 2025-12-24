import 'file_download_mobile.dart'
    if (dart.library.html) 'file_download_web.dart';

/// Abstract class to handle file downloads across platforms
abstract class FileDownloadService {
  void download(String url, {String? filename});
}

/// Factory to get the correct instance
FileDownloadService getFileDownloadService() =>
    FileDownloadServiceImplementation();
