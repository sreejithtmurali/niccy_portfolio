class CertificateModel {
  final String title;
  final String organization;
  final String year;

  const CertificateModel({
    required this.title,
    required this.organization,
    required this.year,
  });

  factory CertificateModel.fromJson(Map<String, dynamic> json) => CertificateModel(
        title: json['title'] ?? '',
        organization: json['organization'] ?? '',
        year: json['year'] ?? '',
      );
}

class AchievementModel {
  final String title;
  final String description;

  const AchievementModel({required this.title, required this.description});

  factory AchievementModel.fromJson(Map<String, dynamic> json) => AchievementModel(
        title: json['title'] ?? '',
        description: json['description'] ?? '',
      );
}
