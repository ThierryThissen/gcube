import '../globals/log.dart' as log;
import 'package:url_launcher/url_launcher.dart';

void getURL(String url) async {
  final Uri uri = Uri.parse(url);
  try {
    await launchUrl(uri);
  } catch (e) {
    log.print('Error: Could not launch $uri because $e');
  }
}