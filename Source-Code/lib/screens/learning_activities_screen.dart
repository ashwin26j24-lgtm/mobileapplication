import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import 'activity_runner_screen.dart';

/// Hub screen listing Askora's four interactive English learning activities.
class LearningActivitiesScreen extends StatelessWidget {
  const LearningActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final cards = <({
      ActivityType type,
      String title,
      String subtitle,
      String countLabel,
      IconData icon,
      Color color,
      Color bg,
    })>[
      (
        type: ActivityType.fillInBlank,
        title: 'Fill in the Blanks',
        subtitle: 'Type the missing word using context clues and hints.',
        countLabel: '${LearningActivityService.fillBlanks.length} prompts',
        icon: Icons.edit_rounded,
        color: colors.primary,
        bg: colors.primaryContainer,
      ),
      (
        type: ActivityType.multipleChoice,
        title: 'Multiple Choice',
        subtitle: 'Pick the clearest and most accurate English option.',
        countLabel: '${LearningActivityService.multipleChoice.length} questions',
        icon: Icons.check_circle_outline_rounded,
        color: colors.secondary,
        bg: colors.secondaryContainer,
      ),
      (
        type: ActivityType.matching,
        title: 'Matching Pairs',
        subtitle: 'Connect common expressions with their clear meanings.',
        countLabel: '${LearningActivityService.matchPairs.length} pairs',
        icon: Icons.compare_arrows_rounded,
        color: colors.tertiary,
        bg: colors.tertiaryContainer,
      ),
      (
        type: ActivityType.sentenceCorrection,
        title: 'Sentence Correction',
        subtitle: 'Spot the mistake and rewrite each sentence accurately.',
        countLabel:
            '${LearningActivityService.sentenceCorrections.length} sentences',
        icon: Icons.spellcheck_rounded,
        color: colors.primary,
        bg: colors.primaryContainer,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Activities')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          ...cards.map(
            (card) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ActivityRunnerScreen(type: card.type),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: card.bg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(card.icon, color: card.color),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(card.title, style: textTheme.titleMedium),
                              const SizedBox(height: 3),
                              Text(card.subtitle, style: textTheme.bodySmall),
                              const SizedBox(height: 6),
                              Text(
                                card.countLabel,
                                style: textTheme.labelSmall?.copyWith(
                                  color: card.color,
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
