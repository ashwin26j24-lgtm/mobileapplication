import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExplore,
    this.currentUser,
  });

  final VoidCallback onExplore;
  final UserAccount? currentUser;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppConstants.appName, style: textTheme.headlineMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      currentUser != null
                          ? 'Welcome, ${currentUser!.fullName}'
                          : AppConstants.tagline,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const OfflineBadge(),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.indigo, AppColors.indigoDark],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'OFFLINE FIRST',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.tealLight,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const Text(
                  'Askora is ready to run offline',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton.icon(
                  onPressed: onExplore,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.indigoDark,
                  ),
                  icon: const Icon(Icons.explore_rounded),
                  label: const Text('Get started'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AskoraCard(
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.palette_outlined, color: colors.secondary),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Consistent Design System', style: textTheme.titleSmall),
                      const SizedBox(height: 2),
                      Text(
                        'Indigo, teal, and clean neutral surfaces with light & dark mode.',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
