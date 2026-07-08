import 'package:flutter/material.dart';

enum PortfolioSection {
  home,
  about,
  skills,
  projects,
  experience,
  education,
  certificates,
  services,
  contact,
}

/// Owns the scroll controller, per-section GlobalKeys, and derived UI state
/// (back-to-top visibility, active nav highlight) so the view stays thin.
class NavViewModel extends ChangeNotifier {
  final ScrollController scrollController = ScrollController();

  final Map<PortfolioSection, GlobalKey> sectionKeys = {
    for (final s in PortfolioSection.values) s: GlobalKey(),
  };

  bool _showBackToTop = false;
  bool get showBackToTop => _showBackToTop;

  PortfolioSection _activeSection = PortfolioSection.home;
  PortfolioSection get activeSection => _activeSection;

  NavViewModel() {
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final shouldShow = scrollController.offset > 480;
    if (shouldShow != _showBackToTop) {
      _showBackToTop = shouldShow;
      notifyListeners();
    }
  }

  void setActive(PortfolioSection section) {
    if (section != _activeSection) {
      _activeSection = section;
      notifyListeners();
    }
  }

  Future<void> scrollTo(PortfolioSection section) async {
    final ctx = sectionKeys[section]?.currentContext;
    if (ctx != null) {
      await Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
      setActive(section);
    }
  }

  Future<void> scrollToTop() async {
    await scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}
