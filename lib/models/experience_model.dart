class ExperienceModel {
  final String role;
  final String company;
  final String duration;
  final List<String> responsibilities;

  const ExperienceModel({
    required this.role,
    required this.company,
    required this.duration,
    required this.responsibilities,
  });

  factory ExperienceModel.fromJson(Map<String, dynamic> json) => ExperienceModel(
        role: json['role'] ?? '',
        company: json['company'] ?? '',
        duration: json['duration'] ?? '',
        responsibilities: List<String>.from(json['responsibilities'] ?? const []),
      );
}
