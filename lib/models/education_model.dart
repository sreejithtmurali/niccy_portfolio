class EducationModel {
  final String degree;
  final String institution;
  final String year;

  const EducationModel({
    required this.degree,
    required this.institution,
    required this.year,
  });

  factory EducationModel.fromJson(Map<String, dynamic> json) => EducationModel(
        degree: json['degree'] ?? '',
        institution: json['institution'] ?? '',
        year: json['year'] ?? '',
      );
}
