import 'package:web/web.dart' as web;

/// Triggers a browser download of a bundled asset.
///
/// [assetPath] is the path as declared in pubspec, e.g. `assets/docs/CV.pdf`.
/// Flutter Web serves assets under an extra `assets/` prefix, hence the
/// doubled `assets/assets/...` URL.
void downloadAsset(String assetPath, {String? fileName}) {
  final anchor = web.HTMLAnchorElement()
    ..href = 'assets/$assetPath'
    ..download = fileName ?? assetPath.split('/').last;
  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
}
