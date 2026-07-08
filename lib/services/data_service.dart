import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

import '../models/profile_model.dart';
import '../models/skill_model.dart';
import '../models/project_model.dart';
import '../models/experience_model.dart';
import '../models/education_model.dart';
import '../models/certificate_model.dart';
import '../models/service_model.dart';

/// Loads all portfolio content from `assets/data/portfolio_data.json`.
/// No personal data is ever hardcoded in the UI layer — everything flows
/// through this service so the site stays data-driven.
class DataService {
  static const _assetPath = 'assets/data/portfolio_data.json';

  Future<PortfolioData> load() async {
    final raw = await rootBundle.loadString(_assetPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;

    return PortfolioData(
      profile: ProfileModel.fromJson(json['profile'] ?? {}),
      socialLinks: SocialLinksModel.fromJson(json['socialLinks'] ?? {}),
      skills: (json['skills'] as List? ?? [])
          .map((e) => SkillModel.fromJson(e))
          .toList(),
      experience: (json['experience'] as List? ?? [])
          .map((e) => ExperienceModel.fromJson(e))
          .toList(),
      projects: (json['projects'] as List? ?? [])
          .map((e) => ProjectModel.fromJson(e))
          .toList(),
      education: (json['education'] as List? ?? [])
          .map((e) => EducationModel.fromJson(e))
          .toList(),
      certificates: (json['certificates'] as List? ?? [])
          .map((e) => CertificateModel.fromJson(e))
          .toList(),
      achievements: (json['achievements'] as List? ?? [])
          .map((e) => AchievementModel.fromJson(e))
          .toList(),
      services: (json['services'] as List? ?? [])
          .map((e) => ServiceModel.fromJson(e))
          .toList(),
    );
  }
}

/// Aggregate container so the ViewModel can hydrate in a single await.
class PortfolioData {
  final ProfileModel profile;
  final SocialLinksModel socialLinks;
  final List<SkillModel> skills;
  final List<ExperienceModel> experience;
  final List<ProjectModel> projects;
  final List<EducationModel> education;
  final List<CertificateModel> certificates;
  final List<AchievementModel> achievements;
  final List<ServiceModel> services;

  const PortfolioData({
    required this.profile,
    required this.socialLinks,
    required this.skills,
    required this.experience,
    required this.projects,
    required this.education,
    required this.certificates,
    required this.achievements,
    required this.services,
  });
}
