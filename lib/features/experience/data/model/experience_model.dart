class ExperienceModel {
  final List<Experience> experience;
  const ExperienceModel({required this.experience});

  factory ExperienceModel.fromJson(Map<String, dynamic> json) =>
      ExperienceModel(
        experience: (json['experience'] as List? ?? [])
            .map((e) => Experience.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class Experience {
  final String jobTitle;
  final String company;
  final String location;
  final String dateFrom;
  final String dateTo;
  final List<String> skills;
  final List<String> technology;

  /// Explicit flag from JSON; null means "derive from dateTo".
  final bool? isCurrentFlag;

  const Experience({
    required this.jobTitle,
    required this.company,
    required this.location,
    required this.dateFrom,
    required this.dateTo,
    required this.skills,
    required this.technology,
    this.isCurrentFlag,
  });

  /// Explicit `isCurrent` in JSON wins; otherwise "Present"/"Current" in dateTo.
  bool get isCurrent =>
      isCurrentFlag ??
      const {'present', 'current', 'now'}.contains(dateTo.trim().toLowerCase());

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
    jobTitle: json['jobTitle'] as String? ?? '',
    company: json['company'] as String? ?? '',
    location: json['location'] as String? ?? '',
    dateFrom: json['dateFrom'] as String? ?? '',
    dateTo: json['dateTo'] as String? ?? '',
    skills: (json['skills'] as List? ?? []).map((e) => '$e').toList(),
    technology: (json['technology'] as List? ?? []).map((e) => '$e').toList(),
    isCurrentFlag: json['isCurrent'] as bool?,
  );
}
