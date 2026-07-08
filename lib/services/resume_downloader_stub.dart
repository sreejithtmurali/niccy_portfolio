/// Non-web fallback. Mobile/desktop builds fall back to the OS-level
/// share/open behavior via url_launcher (handled by the caller), so this
/// stays a harmless no-op rather than crashing on unsupported platforms.
class ResumeDownloader {
  static void view(String assetPath) {}
  static void download(String assetPath, {String fileName = 'resume.pdf'}) {}
}
