import 'package:material_ui/material_ui.dart';

import '../services/services.dart';
import '../theme/theme.dart';
import 'phone_practice_screen.dart';

/// Lists practical offline telephone conversation scenarios for Askora.
class TelephoneConversationsScreen extends StatelessWidget {
  const TelephoneConversationsScreen({
    super.key,
    this.scenarioService = const PhoneScenarioService(),
  });

  final PhoneScenarioService scenarioService;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final scenarios = scenarioService.getAll();

    return Scaffold(
      appBar: AppBar(title: const Text('Telephone Conversations')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.teal, Color(0xFF115E59)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.phone_in_talk_rounded,
                  color: AppColors.white,
                  size: 34,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Practical Call Scenarios',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Read realistic examples, then practice choosing clear replies.',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.86),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ...scenarios.map(
            (scenario) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PhonePracticeScreen(scenario: scenario),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: colors.secondaryContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(scenario.icon, color: colors.secondary),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(scenario.title, style: textTheme.titleSmall),
                              const SizedBox(height: 3),
                              Text(
                                scenario.subtitle,
                                style: textTheme.bodySmall,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${scenario.difficulty} • ${scenario.durationLabel} • ${scenario.practiceSteps.length} practice prompts',
                                style: textTheme.labelSmall?.copyWith(
                                  color: colors.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: colors.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
