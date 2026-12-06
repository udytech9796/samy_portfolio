import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../model/projects_model.dart';

class ProjectsRepo {
  Future<ProjectsModel> loadProjects() async {
    final s = await rootBundle.loadString('assets/data/projects.json');
    return ProjectsModel.fromJson(json.decode(s));
  }
}
