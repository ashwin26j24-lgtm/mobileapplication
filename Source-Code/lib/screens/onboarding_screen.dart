import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';
import '../theme/theme.dart';

/// Three-screen swipeable onboarding introducing learning materials,
/// communication practice, and progress tracking.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onFinished,
  });

  final VoidCallback onFinished;

  static const List<OnboardingItem> pages = [
    OnboardingItem(
      badge: '01 • LEARNING MATERIALS',
      title: 'Structured Learning Materials',
      description:
          'Explore curated offline lessons, key concepts, and practical guides designed for focused study anywhere.',
      icon: Icons.menu_book_rounded,
      accentColor: AppColors.indigo,
    ),
    OnboardingItem(
      badge: '02 • COMMUNICATION PRACTICE',
      title: 'Build Real Communication Skills',
      description:
          'Sharpen your confidence with guided prompts, everyday scenarios, and interactive Q&A practice offline.',
      icon: Icons.forum_rounded,
      accentColor: AppColors.teal,
    ),
    OnboardingItem(
      badge: '03 • PROGRESS TRACKING',
      title: 'Track Your Progress Locally',
      description:
          'Monitor completed topics, practice streaks, and personal milestones stored privately on your device.',
      icon: Icons.insights_rounded,
      accentColor: AppColors.amber,
    ),
  ];

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  bool get _isLastPage => _currentPage == OnboardingScreen.pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_isLastPage) {
      widget.onFinished();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 4),
              child: Row(
                children: [
                  Text(
                    AppConstants.appName,
                    style: textTheme.titleMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  if (!_isLastPage)
                    TextButton(
                      onPressed: widget.onFinished,
                      child: const Text('Skip'),
                    ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: OnboardingScreen.pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final item = OnboardingScreen.pages[index];
                  final accent = isDark && item.accentColor == AppColors.indigo
                      ? AppColors.indigoLight
                      : item.accentColor;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 148,
                          height: 148,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: isDark ? 0.22 : 0.12),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: accent.withValues(alpha: 0.35),
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            item.icon,
                            size: 68,
                            color: accent,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        Text(
                          item.badge,
                          style: textTheme.labelSmall?.copyWith(
                            color: accent,
                            letterSpacing: 1.1,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm + 4),
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: textTheme.headlineSmall,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          item.description,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(OnboardingScreen.pages.length, (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: isActive ? 28 : 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? colors.primary
                              : colors.outline.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: _nextPage,
                      child: Text(_isLastPage ? 'Get Started' : 'Next'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
