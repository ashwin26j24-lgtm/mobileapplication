import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Home dashboard with welcome message, daily activities, recent topics,
/// learning progress summary, and a profile shortcut.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onExplore,
    this.onPractice,
    this.onOpenProgress,
    this.onOpenProfile,
    this.currentUser,
    this.progressSummary = LearningProgressSummary.initial,
    this.recentTopics = const [],
  });

  final VoidCallback onExplore;
  final VoidCallback? onPractice;
  final VoidCallback? onOpenProgress;
  final VoidCallback? onOpenProfile;
  final UserAccount? currentUser;
  final LearningProgressSummary progressSummary;
  final List<RecentTopic> recentTopics;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<DailyActivity> _activities;

  @override
  void initState() {
    super.initState();
    _activities = List<DailyActivity>.from(DailyActivity.defaults);
  }

  void _toggleActivity(String id) {
    setState(() {
      _activities = _activities.map((item) {
        if (item.id != id) return item;
        return item.copyWith(completed: !item.completed);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final completedDaily = _activities.where((a) => a.completed).length;
    final greeting = widget.currentUser != null
        ? 'Welcome, ${widget.currentUser!.fullName}'
        : AppConstants.tagline;

    return SafeArea(
      child: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Header with Welcome Message, Offline Badge, and Profile Shortcut
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppConstants.appName, style: textTheme.headlineMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(greeting, style: textTheme.bodyMedium),
                  ],
                ),
              ),
              const OfflineBadge(),
              const SizedBox(width: AppSpacing.sm),
              IconButton(
                tooltip: 'Open profile',
                onPressed: widget.onOpenProfile,
                style: IconButton.styleFrom(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.primary,
                ),
                icon: Icon(
                  (widget.currentUser?.isGuest ?? true)
                      ? Icons.person_outline_rounded
                      : Icons.person_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          // Welcome Banner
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
                  'DAILY LEARNING HUB',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.tealLight,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const Text(
                  'Keep learning and practicing offline every day',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: widget.onExplore,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.indigoDark,
                      ),
                      icon: const Icon(Icons.menu_book_rounded),
                      label: const Text('Start learning'),
                    ),
                    if (widget.onPractice != null)
                      OutlinedButton.icon(
                        onPressed: widget.onPractice,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.white,
                          side: const BorderSide(color: AppColors.white),
                        ),
                        icon: const Icon(Icons.forum_outlined),
                        label: const Text('Open practice'),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          // Learning Progress Summary
          LearningProgressCard(
            summary: widget.progressSummary,
            completedDailyCount: completedDaily,
            totalDailyCount: _activities.length,
            onViewProgress: widget.onOpenProgress,
          ),
          const SizedBox(height: AppSpacing.xl),
          // Daily Activities
          Text('Daily Activities', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm + 2),
          ..._activities.map(
            (activity) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DailyActivityCard(
                activity: activity,
                onToggle: () => _toggleActivity(activity.id),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          // Recent Topics
          Row(
            children: [
              Text('Recent Topics', style: textTheme.titleMedium),
              const Spacer(),
              TextButton(
                onPressed: widget.onExplore,
                child: const Text('Explore'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (widget.recentTopics.isEmpty)
            AskoraCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  Icon(
                    Icons.history_edu_outlined,
                    size: 34,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text('No recent topics yet', style: textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(
                    'Open the Learn tab to begin your first offline topic.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton.icon(
                    onPressed: widget.onExplore,
                    icon: const Icon(Icons.menu_book_outlined),
                    label: const Text('Browse lessons'),
                  ),
                ],
              ),
            )
          else
            ...widget.recentTopics.map(
              (topic) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: RecentTopicTile(
                  topic: topic,
                  onTap: widget.onExplore,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
