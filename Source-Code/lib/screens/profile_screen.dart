import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// User profile and local account settings tab for Askora.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.currentUser,
    this.onSignOut,
  });

  final UserAccount? currentUser;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isGuest = currentUser?.isGuest ?? true;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          AskoraCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: colors.primaryContainer,
                  child: Icon(
                    isGuest ? Icons.explore_outlined : Icons.person_rounded,
                    size: 28,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentUser?.fullName ?? 'Guest User',
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isGuest
                            ? 'Guest session (offline)'
                            : (currentUser?.email ?? ''),
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          Card(
            child: ListTile(
              leading: Icon(Icons.phone_android, color: colors.primary),
              title: const Text(AppConstants.appName),
              subtitle: const Text(
                'Version ${AppConstants.appVersion} (${AppConstants.packageId})',
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          Card(
            child: ListTile(
              leading: Icon(Icons.wifi_off_rounded, color: colors.secondary),
              title: const Text('Offline-first design'),
              subtitle: const Text('All learning progress stays on your device.'),
            ),
          ),
          if (onSignOut != null) ...[
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                onPressed: onSignOut,
                icon: const Icon(Icons.logout_rounded),
                label: Text(isGuest ? 'Exit Guest Session' : 'Sign Out'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
