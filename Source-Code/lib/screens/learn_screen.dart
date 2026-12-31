import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'lesson_detail_screen.dart';

/// Learning materials tab organizing English topics into categories.
class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    this.categoryService = const LearningCategoryService(),
    this.lessonService = const CommunicationLessonService(),
  });

  final LearningCategoryService categoryService;
  final CommunicationLessonService lessonService;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _selectedLevel = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCategoryLesson(LearningCategory category) {
    final lesson = widget.lessonService.getByCategory(category.id);
    if (lesson == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonDetailScreen(category: category, lesson: lesson),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filtered = widget.categoryService.filter(
      query: _query,
      level: _selectedLevel,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Learn')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.indigo, AppColors.indigoDark],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.menu_book_rounded,
                  color: AppColors.tealLight,
                  size: 34,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'English Learning Categories',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${LearningCategoryService.categories.length} structured categories ready offline.',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.82),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search English categories or topics...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: LearningCategoryService.levels.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final level = LearningCategoryService.levels[index];
                final selected = level == _selectedLevel;
                return ChoiceChip(
                  label: Text(level),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedLevel = level),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (filtered.isEmpty)
            AskoraCard(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_rounded,
                    size: 36,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text('No matching categories found', style: textTheme.titleSmall),
                ],
              ),
            )
          else
            ...filtered.map(
              (category) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: LearningCategoryCard(
                  category: category,
                  onTap: () => _openCategoryLesson(category),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
