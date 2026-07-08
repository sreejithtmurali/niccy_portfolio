import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:url_launcher/url_launcher.dart';
import 'resume_downloader.dart';

/// Thin wrapper around url_launcher so widgets don't import the package
/// directly and error handling lives in one place.
class UrlService {
  UrlService._();

  static Future<void> open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openEmail(String email, {String subject = ''}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query: subject.isNotEmpty ? 'subject=$subject' : null,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  static Future<void> openPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  static Future<void> openWhatsApp(String phone) async {
    final sanitized = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    await open('https://wa.me/$sanitized');
  }

  /// Opens the bundled resume PDF asset for viewing. On web this opens the
  /// real asset URL in a new tab; on other platforms it defers to the OS
  /// document viewer via url_launcher.
  static Future<void> openResume(String assetPath) async {
    if (kIsWeb) {
      ResumeDownloader.view(assetPath);
    } else {
      await open(assetPath);
    }
  }

  /// Triggers an actual file download of the resume asset (web) — the
  /// "Download Resume" button's primary action.
  static Future<void> downloadResume(String assetPath) async {
    if (kIsWeb) {
      ResumeDownloader.download(assetPath);
    } else {
      await open(assetPath);
    }
  }
}

