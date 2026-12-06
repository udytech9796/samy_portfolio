import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../../../core/helpers/file_download.dart';
import '../model/personal_info.dart';

class SidebarRepo {
  PersonalInfo? _cache;

  /// Cached: the desktop and mobile sidebars both read it.
  Future<PersonalInfo> loadPersonalInfo() async {
    if (_cache != null) return _cache!;
    final s = await rootBundle.loadString('assets/data/personal_info.json');
    return _cache = PersonalInfo.fromJson(json.decode(s));
  }

  void downloadCV(PersonalInfo info) {
    if (info.cvFile.isEmpty) return;
    downloadAsset(info.cvFile);
  }
}
