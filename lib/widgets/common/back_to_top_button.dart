import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../viewmodels/nav_viewmodel.dart';

class BackToTopButton extends StatelessWidget {
  const BackToTopButton({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavViewModel>();
    return AnimatedSlide(
      duration: const Duration(milliseconds: 250),
      offset: nav.showBackToTop ? Offset.zero : const Offset(0, 2),
      curve: Curves.easeOut,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: nav.showBackToTop ? 1 : 0,
        child: IgnorePointer(
          ignoring: !nav.showBackToTop,
          child: FloatingActionButton(
            onPressed: nav.scrollToTop,
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.keyboard_arrow_up_rounded, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
