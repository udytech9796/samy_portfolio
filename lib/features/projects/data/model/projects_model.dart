class ProjectsModel {
  final List<Projects> projects;
  const ProjectsModel({required this.projects});

  factory ProjectsModel.fromJson(Map<String, dynamic> json) => ProjectsModel(
    projects: (json['projects'] as List? ?? [])
        .map((e) => Projects.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

class Projects {
  final String projectName;
  final String imageUrl;
  final List<String> imagePaths;
  final List<ProjectLink> links;
  final List<String> information;

  /// Material icon name shown on the cover when there is no image.
  final String icon;

  /// Shows a disabled "Working on it" button when there are no links.
  final bool inProgress;

  const Projects({
    required this.projectName,
    required this.imageUrl,
    required this.imagePaths,
    required this.links,
    required this.information,
    this.icon = '',
    this.inProgress = false,
  });

  factory Projects.fromJson(Map<String, dynamic> json) {
    final links = (json['links'] as List? ?? [])
        .map((e) => ProjectLink.fromJson(e as Map<String, dynamic>))
        .toList();
    // Backwards-compatible with the original googleLink/appleLink/webLink keys.
    for (final (key, label) in const [
      ('googleLink', 'Android'),
      ('appleLink', 'iOS'),
      ('webLink', 'Web'),
    ]) {
      final url = json[key] as String? ?? '';
      if (url.isNotEmpty) links.add(ProjectLink(label: label, url: url));
    }
    return Projects(
      projectName: json['projectName'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      imagePaths: (json['imagePaths'] as List? ?? []).map((e) => '$e').toList(),
      links: links.where((l) => l.url.isNotEmpty).toList(),
      information: (json['information'] as List? ?? [])
          .map((e) => '$e')
          .toList(),
      icon: json['icon'] as String? ?? '',
      inProgress: json['inProgress'] as bool? ?? false,
    );
  }
}

class ProjectLink {
  final String label;
  final String url;
  const ProjectLink({required this.label, required this.url});

  factory ProjectLink.fromJson(Map<String, dynamic> json) => ProjectLink(
    label: json['label'] as String? ?? '',
    url: json['url'] as String? ?? '',
  );
}
