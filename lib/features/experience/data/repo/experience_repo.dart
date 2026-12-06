import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../model/experience_model.dart';

class ExperienceRepo {
  Future<ExperienceModel> loadExperience() async {
    final s = await rootBundle.loadString('assets/data/experience.json');
    return ExperienceModel.fromJson(json.decode(s));
  }
}
