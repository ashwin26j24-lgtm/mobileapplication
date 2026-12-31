import 'package:material_ui/material_ui.dart';

/// Consistent spacing and border-radius tokens for Askora layouts.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;

  static const double cardRadius = 20;
  static const double buttonRadius = 14;
  static const double inputRadius = 14;
  static const double pillRadius = 999;

  static const EdgeInsets screenPadding = EdgeInsets.fromLTRB(20, 18, 20, 24);
}
