import 'dart:html' as html;

/// Web implementation: builds an anchor element pointing at the bundled
/// asset and either opens it in a new tab (view) or triggers a browser
/// download (download), matching how static assets are served under
/// Flutter Web's `assets/` path.
class ResumeDownloader {
  static void view(String assetPath) {
    html.window.open(assetPath, '_blank');
  }

  static void download(String assetPath, {String fileName = 'resume.pdf'}) {
    final anchor = html.AnchorElement(href: assetPath)
      ..download = fileName
      ..target = '_blank';
    html.document.body?.append(anchor);
    anchor.click();
    anchor.remove();
  }
}
