class ProfileModel {
  final String fullName;
  final String title;
  final String subtitle;
  final String summary;
  final String location;
  final String email;
  final String phone;
  final String? profileImage;
  final String resumeAsset;

  const ProfileModel({
    required this.fullName,
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.location,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.resumeAsset,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        fullName: json['fullName'] ?? '',
        title: json['title'] ?? '',
        subtitle: json['subtitle'] ?? '',
        summary: json['summary'] ?? '',
        location: json['location'] ?? '',
        email: json['email'] ?? '',
        phone: json['phone'] ?? '',
        profileImage: json['profileImage'],
        resumeAsset: json['resumeAsset'] ?? '',
      );

  /// First letter(s) used for the avatar placeholder when no photo exists.
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }
}

class SocialLinksModel {
  final String? github;
  final String? linkedin;
  final String? email;
  final String? phone;
  final String? whatsapp;

  const SocialLinksModel({
    this.github,
    this.linkedin,
    this.email,
    this.phone,
    this.whatsapp,
  });

  factory SocialLinksModel.fromJson(Map<String, dynamic> json) => SocialLinksModel(
        github: json['github'],
        linkedin: json['linkedin'],
        email: json['email'],
        phone: json['phone'],
        whatsapp: json['whatsapp'],
      );
}
