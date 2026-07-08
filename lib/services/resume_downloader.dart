// Conditional export: picks the web implementation when compiled for the
// web (dart:html available) and a harmless no-op fallback otherwise, so the
// same call site works across all Flutter targets.
export 'resume_downloader_stub.dart'
    if (dart.library.html) 'resume_downloader_web.dart';
