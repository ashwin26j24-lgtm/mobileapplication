import 'package:material_ui/material_ui.dart';

/// Data model for one swipeable onboarding slide in Askora.
class OnboardingItem {
  const OnboardingItem({
    required this.badge,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
  });

  final String badge;
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
}
