import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../model/about_model.dart';

class AboutRepo {
  Future<AboutModel> loadAbout() async {
    final s = await rootBundle.loadString('assets/data/about.json');
    return AboutModel.fromJson(json.decode(s));
  }
}
