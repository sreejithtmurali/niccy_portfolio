class SkillModel {
  final String category;
  final List<String> items;

  const SkillModel({required this.category, required this.items});

  factory SkillModel.fromJson(Map<String, dynamic> json) => SkillModel(
        category: json['category'] ?? '',
        items: List<String>.from(json['items'] ?? const []),
      );
}
