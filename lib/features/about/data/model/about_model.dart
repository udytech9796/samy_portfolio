class AboutModel {
  final List<String> about;
  final List<Education> education;
  final List<SkillGroup> skillGroups;
  final List<String> interests;
  final List<Languages> languages;
  final List<String> courses;

  const AboutModel({
    required this.about,
    required this.education,
    required this.skillGroups,
    required this.interests,
    required this.languages,
    this.courses = const [],
  });

  factory AboutModel.fromJson(Map<String, dynamic> json) => AboutModel(
    about: _strings(json['about']),
    education: (json['education'] as List? ?? [])
        .map((e) => Education.fromJson(e as Map<String, dynamic>))
        .toList(),
    skillGroups: (json['skillGroups'] as List? ?? [])
        .map((e) => SkillGroup.fromJson(e as Map<String, dynamic>))
        .toList(),
    interests: _strings(json['interests']),
    languages: (json['languages'] as List? ?? [])
        .map((e) => Languages.fromJson(e as Map<String, dynamic>))
        .toList(),
    courses: _strings(json['courses']),
  );
}

class Education {
  final String title;
  final String location;
  final String year;

  /// Optional override for the initials box; derived from [title] otherwise.
  final String? initials;

  const Education({
    required this.title,
    required this.location,
    required this.year,
    this.initials,
  });

  factory Education.fromJson(Map<String, dynamic> json) => Education(
    title: json['title'] as String? ?? '',
    location: json['location'] as String? ?? '',
    year: json['year']?.toString() ?? '',
    initials: json['initials'] as String?,
  );
}

class SkillGroup {
  final String title;
  final List<String> items;
  const SkillGroup({required this.title, required this.items});

  factory SkillGroup.fromJson(Map<String, dynamic> json) => SkillGroup(
    title: json['title'] as String? ?? '',
    items: _strings(json['items']),
  );
}

class Languages {
  final String language;
  final String level;
  const Languages({required this.language, required this.level});

  factory Languages.fromJson(Map<String, dynamic> json) => Languages(
    language: json['language'] as String? ?? '',
    level: json['level'] as String? ?? '',
  );
}

List<String> _strings(dynamic v) =>
    (v as List? ?? []).map((e) => e.toString()).toList();
