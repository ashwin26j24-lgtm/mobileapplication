import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'lesson_detail_screen.dart';
import 'saved_screen.dart';

/// Learning materials tab with search, level filter, and offline bookmarks.
class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    this.categoryService = const LearningCategoryService(),
    this.lessonService = const CommunicationLessonService(),
    this.bookmarkService = const BookmarkService(),
    this.language = AppLanguage.english,
  });

  final LearningCategoryService categoryService;
  final CommunicationLessonService lessonService;
  final BookmarkService bookmarkService;
  final AppLanguage language;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _bookmarkedIds = {};
  String _query = '';
  String _selectedLevel = 'All';

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadBookmarks() async {
    final ids = await widget.bookmarkService.loadBookmarkedIds();
    if (!mounted) return;
    setState(() {
      _bookmarkedIds
        ..clear()
        ..addAll(ids);
    });
  }

  void _toggleBookmark(String id) {
    setState(() {
      if (_bookmarkedIds.contains(id)) {
        _bookmarkedIds.remove(id);
      } else {
        _bookmarkedIds.add(id);
      }
    });
    widget.bookmarkService.saveBookmarkedIds(_bookmarkedIds);
  }

  void _openCategoryLesson(LearningCategory category) {
    final lesson = widget.lessonService.getByCategory(category.id);
    if (lesson == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonDetailScreen(
          category: category,
          lesson: lesson,
          initialBookmarked: _bookmarkedIds.contains(category.id),
          onToggleBookmark: () => _toggleBookmark(category.id),
        ),
      ),
    );
  }

  void _openBookmarks() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SavedScreen(
          initialBookmarkedIds: Set<String>.from(_bookmarkedIds),
          categoryService: widget.categoryService,
          lessonService: widget.lessonService,
          onToggleBookmark: _toggleBookmark,
        ),
      ),
    );
  }

  List<LearningCategory> _filterCategories() {
    final normalized = _query.trim().toLowerCase();
    return widget.categoryService.getAll().where((category) {
      final matchesLevel =
          _selectedLevel == 'All' || category.levelLabel == _selectedLevel;
      if (!matchesLevel) return false;
      if (normalized.isEmpty) return true;

      final matchesCategory = category.title.toLowerCase().contains(normalized) ||
          category.subtitle.toLowerCase().contains(normalized) ||
          category.keyTopics.any((t) => t.toLowerCase().contains(normalized));
      if (matchesCategory) return true;

      final lesson = widget.lessonService.getByCategory(category.id);
      if (lesson == null) return false;
      return lesson.title.toLowerCase().contains(normalized) ||
          lesson.explanation.toLowerCase().contains(normalized) ||
          lesson.usefulPhrases.any((p) => p.toLowerCase().contains(normalized));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filtered = _filterCategories();

    return Scaffold(
      appBar: AppBar(
        title: Text(LocalizationService.tr(widget.language, 'tab_learn')),
        actions: [
          IconButton(
            tooltip: 'Saved bookmarks (${_bookmarkedIds.length})',
            icon: Icon(
              _bookmarkedIds.isNotEmpty
                  ? Icons.bookmarks_rounded
                  : Icons.bookmarks_outlined,
            ),
            onPressed: _openBookmarks,
          ),
        ],
      ),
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
                      Text(
                        LocalizationService.tr(
                          widget.language,
                          'learn_banner_title',
                        ),
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${LearningCategoryService.categories.length} categories • ${_bookmarkedIds.length} bookmarked.',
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
              hintText: 'Search categories, lessons, or phrases...',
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
                  Text('No matching materials found', style: textTheme.titleSmall),
                ],
              ),
            )
          else
            ...filtered.map((category) {
              final ta = widget.language == AppLanguage.tamil
                  ? LocalizationService.categoryTamilFor(category.id)
                  : null;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: LearningCategoryCard(
                  category: category,
                  isBookmarked: _bookmarkedIds.contains(category.id),
                  secondaryTitle: ta?.titleTa,
                  secondaryNote: ta?.noteTa,
                  onToggleBookmark: () => _toggleBookmark(category.id),
                  onTap: () => _openCategoryLesson(category),
                ),
              );
            }),
        ],
      ),
    );
  }
}
