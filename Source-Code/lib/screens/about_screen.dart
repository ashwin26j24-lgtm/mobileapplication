import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({
    super.key,
    this.currentUser,
    this.onSignOut,
  });

  final UserAccount? currentUser;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (currentUser != null) ...[
            Card(
              child: ListTile(
                leading: Icon(
                  currentUser!.isGuest ? Icons.explore_outlined : Icons.person,
                  color: colors.primary,
                ),
                title: Text(currentUser!.fullName),
                subtitle: Text(
                  currentUser!.isGuest ? 'Guest session (offline)' : currentUser!.email,
                ),
                trailing: onSignOut != null
                    ? TextButton(
                        onPressed: onSignOut,
                        child: const Text('Sign Out'),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 12),
          ],
          Card(
            child: ListTile(
              leading: Icon(Icons.phone_android, color: colors.primary),
              title: const Text(AppConstants.appName),
              subtitle: const Text(
                'Version ${AppConstants.appVersion} (${AppConstants.packageId})',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.wifi_off, color: colors.secondary),
              title: const Text('Offline-first design'),
              subtitle: const Text(
                'Runs locally on Android without requiring internet access.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
