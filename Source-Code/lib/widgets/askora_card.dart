import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Reusable elevated-flat card wrapper adhering to Askora spacing tokens.
class AskoraCard extends StatelessWidget {
  const AskoraCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}
