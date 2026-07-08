import 'package:flutter/material.dart';
import '../services/data_service.dart';
import '../models/profile_model.dart';
import '../models/skill_model.dart';
import '../models/project_model.dart';
import '../models/experience_model.dart';
import '../models/education_model.dart';
import '../models/certificate_model.dart';
import '../models/service_model.dart';
import 'nav_viewmodel.dart';

enum LoadState { loading, loaded, error }

/// The single source of truth for all resume-derived content shown across
/// the site. Views read from here — never from hardcoded strings.
class PortfolioViewModel extends ChangeNotifier {
  final DataService _dataService = DataService();

  LoadState _state = LoadState.loading;
  LoadState get state => _state;

  late ProfileModel profile;
  late SocialLinksModel socialLinks;
  List<SkillModel> skills = [];
  List<ExperienceModel> experience = [];
  List<ProjectModel> projects = [];
  List<EducationModel> education = [];
  List<CertificateModel> certificates = [];
  List<AchievementModel> achievements = [];
  List<ServiceModel> services = [];

  PortfolioViewModel() {
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await _dataService.load();
      profile = data.profile;
      socialLinks = data.socialLinks;
      skills = data.skills;
      experience = data.experience;
      projects = data.projects;
      education = data.education;
      certificates = data.certificates;
      achievements = data.achievements;
      services = data.services;
      _state = LoadState.loaded;
    } catch (_) {
      _state = LoadState.error;
    }
    notifyListeners();
  }

  // Section visibility — automatically hidden when the resume has no data
  // for that section, per the "no invented content" requirement.
  bool get hasExperience => experience.isNotEmpty;
  bool get hasProjects => projects.isNotEmpty;
  bool get hasEducation => education.isNotEmpty;
  bool get hasCertificates => certificates.isNotEmpty;
  bool get hasAchievements => achievements.isNotEmpty;
  bool get hasServices => services.isNotEmpty;
  bool get hasSkills => skills.isNotEmpty;

  bool shouldShowSection(PortfolioSection section) {
    switch (section) {
      case PortfolioSection.home:
      case PortfolioSection.about:
      case PortfolioSection.contact:
        return true;
      case PortfolioSection.skills:
        return hasSkills;
      case PortfolioSection.projects:
        return hasProjects;
      case PortfolioSection.experience:
        return hasExperience;
      case PortfolioSection.education:
        return hasEducation;
      case PortfolioSection.certificates:
        return hasCertificates || hasAchievements;
      case PortfolioSection.services:
        return hasServices;
    }
  }
}
