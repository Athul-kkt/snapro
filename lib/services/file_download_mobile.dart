import 'package:url_launcher/url_launcher.dart';
import 'file_download_service.dart';

class FileDownloadServiceImplementation implements FileDownloadService {
  @override
  void download(String url, {String? filename}) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      // Ideally we would use a different mode for pure download if available,
      // but for now creating a new tab/external application is safer for "download" semantics on mobile
      // where writing to disk directly requires more permissions/setup.
      // Using externalApplication to force open in browser which handles downloads.
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
