class ProjectModel {
  final String name;
  final String description;
  final List<String> technologies;
  final List<String> features;
  final String? github;
  final String? liveDemo;
  final String? apk;

  const ProjectModel({
    required this.name,
    required this.description,
    required this.technologies,
    required this.features,
    this.github,
    this.liveDemo,
    this.apk,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) => ProjectModel(
        name: json['name'] ?? '',
        description: json['description'] ?? '',
        technologies: List<String>.from(json['technologies'] ?? const []),
        features: List<String>.from(json['features'] ?? const []),
        github: json['github'],
        liveDemo: json['liveDemo'],
        apk: json['apk'],
      );
}
