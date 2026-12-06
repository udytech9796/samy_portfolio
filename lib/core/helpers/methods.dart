import 'package:url_launcher/url_launcher.dart';

/// Opens [url] in a new browser tab.
Future<void> openInNewTab(String url) async {
  if (url.trim().isEmpty) return;
  final ok = await launchUrl(
    Uri.parse(url),
    webOnlyWindowName: '_blank',
    mode: LaunchMode.externalApplication,
  );
  if (!ok) throw 'Could not launch $url';
}

/// Up to [max] upper-case initials from [text], skipping filler words.
/// "Bachelor of Computer Science" -> "CS", "Acme Corp" -> "AC".
String initialsOf(String text, {int max = 2}) {
  const stopWords = {
    'of',
    'in',
    'and',
    'the',
    'for',
    'at',
    '&',
    '-',
    'bachelor',
    'bachelors',
    "bachelor's",
    'master',
    'masters',
    "master's",
    'bsc',
    'msc',
    'ba',
    'ma',
    'b.sc',
    'm.sc',
    'b.sc.',
    'm.sc.',
    'degree',
    'diploma',
  };
  final words = text
      .replaceAll(RegExp(r'[()\[\],]'), ' ')
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  var meaningful = words
      .where((w) => !stopWords.contains(w.toLowerCase()))
      .toList();
  if (meaningful.isEmpty) meaningful = words;
  final letters = meaningful
      .map((w) => w.substring(0, 1).toUpperCase())
      .where((c) => RegExp(r'[A-Za-z0-9؀-ۿ]').hasMatch(c))
      .take(max)
      .join();
  return letters.isEmpty ? '?' : letters;
}
