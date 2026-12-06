class PersonalInfo {
  final String image;
  final String fullName;
  final String professionalTitle;
  final String email;
  final String phone;
  final String location;
  final String linkedIn;
  final String gitHub;

  /// Path of the CV inside the bundle, e.g. `assets/docs/Jane_Doe_CV.pdf`.
  final String cvFile;

  const PersonalInfo({
    required this.image,
    required this.fullName,
    required this.professionalTitle,
    required this.email,
    required this.phone,
    this.location = '',
    this.linkedIn = '',
    this.gitHub = '',
    this.cvFile = '',
  });

  factory PersonalInfo.fromJson(Map<String, dynamic> json) => PersonalInfo(
    image: json['image'] as String? ?? '',
    fullName: json['fullName'] as String? ?? '',
    professionalTitle: json['professionalTitle'] as String? ?? '',
    email: json['email'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    location: json['location'] as String? ?? '',
    linkedIn: json['linkedIn'] as String? ?? '',
    gitHub: json['gitHub'] as String? ?? '',
    cvFile: json['cvFile'] as String? ?? '',
  );
}
