import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// User profile and settings tab supporting profile editing, theme switching,
/// language switching, logout, and confirmed learning progress reset.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.currentUser,
    this.themeMode = ThemeMode.system,
    this.language = AppLanguage.english,
    this.onThemeModeChanged,
    this.onLanguageChanged,
    this.onEditProfileName,
    this.onResetProgress,
    this.onSignOut,
  });

  final UserAccount? currentUser;
  final ThemeMode themeMode;
  final AppLanguage language;
  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final ValueChanged<AppLanguage>? onLanguageChanged;
  final ValueChanged<String>? onEditProfileName;
  final Future<void> Function()? onResetProgress;
  final VoidCallback? onSignOut;

  Future<void> _showEditNameDialog(BuildContext context) async {
    final controller = TextEditingController(
      text: currentUser?.fullName ?? '',
    );
    String? errorText;

    final updatedName = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Edit Display Name'),
              content: TextField(
                controller: controller,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  errorText: errorText,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    final trimmed = controller.text.trim();
                    if (trimmed.length < 2) {
                      setDialogState(
                        () => errorText = 'Enter at least 2 characters',
                      );
                      return;
                    }
                    Navigator.of(dialogContext).pop(trimmed);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    controller.dispose();
    if (updatedName != null && onEditProfileName != null) {
      onEditProfileName!(updatedName);
    }
  }

  Future<void> _confirmResetProgress(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Reset Learning Progress?'),
          content: const Text(
            'This will clear saved practice scores and checklist completions on this device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && onResetProgress != null) {
      await onResetProgress!();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Learning progress has been reset.'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isGuest = currentUser?.isGuest ?? true;

    return Scaffold(
      appBar: AppBar(title: Text(LocalizationService.tr(language, 'tab_profile'))),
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
                if (onEditProfileName != null && currentUser != null)
                  IconButton(
                    tooltip: 'Edit profile name',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => _showEditNameDialog(context),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            LocalizationService.tr(language, 'language_settings'),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          AskoraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  LocalizationService.tr(language, 'language_hint'),
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                SegmentedButton<AppLanguage>(
                  segments: AppLanguage.values
                      .map(
                        (lang) => ButtonSegment<AppLanguage>(
                          value: lang,
                          icon: const Icon(Icons.translate_rounded),
                          label: Text(lang.nativeName),
                        ),
                      )
                      .toList(),
                  selected: {language},
                  onSelectionChanged: onLanguageChanged == null
                      ? null
                      : (selection) => onLanguageChanged!(selection.first),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            LocalizationService.tr(language, 'theme_settings'),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          AskoraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Choose how Askora looks on your device.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                SegmentedButton<ThemeMode>(
                  segments: const [
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.system,
                      icon: Icon(Icons.settings_brightness_outlined),
                      label: Text('System'),
                    ),
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.light,
                      icon: Icon(Icons.light_mode_outlined),
                      label: Text('Light'),
                    ),
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.dark,
                      icon: Icon(Icons.dark_mode_outlined),
                      label: Text('Dark'),
                    ),
                  ],
                  selected: {themeMode},
                  onSelectionChanged: onThemeModeChanged == null
                      ? null
                      : (selection) => onThemeModeChanged!(selection.first),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            LocalizationService.tr(language, 'app_info'),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: ListTile(
              leading: Icon(Icons.phone_android, color: colors.primary),
              title: const Text(AppConstants.appName),
              subtitle: const Text(
                'Version ${AppConstants.appVersion} (${AppConstants.packageId})',
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Icon(Icons.wifi_off_rounded, color: colors.secondary),
              title: const Text('Offline-first design'),
              subtitle: const Text('All learning progress stays on your device.'),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            LocalizationService.tr(language, 'account_data'),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          if (onResetProgress != null) ...[
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.error,
                  side: BorderSide(color: colors.error.withValues(alpha: 0.5)),
                ),
                onPressed: () => _confirmResetProgress(context),
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(
                  LocalizationService.tr(language, 'reset_progress'),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (onSignOut != null)
            SizedBox(
              height: 50,
              child: FilledButton.icon(
                onPressed: onSignOut,
                icon: const Icon(Icons.logout_rounded),
                label: Text(
                  LocalizationService.tr(
                    language,
                    isGuest ? 'exit_guest' : 'sign_out',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
