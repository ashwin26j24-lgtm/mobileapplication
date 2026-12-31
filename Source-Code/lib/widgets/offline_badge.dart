import 'package:material_ui/material_ui.dart';

/// Compact badge indicating Askora is operating offline.
class OfflineBadge extends StatelessWidget {
  const OfflineBadge({super.key, this.label = 'Offline ready'});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.wifi_off, size: 16, color: colors.primary),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}
