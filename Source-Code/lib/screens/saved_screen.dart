import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'lesson_detail_screen.dart';

/// Shows saved favourite learning topics with offline search and quick removal.
class SavedScreen extends StatefulWidget {
  const SavedScreen({
    super.key,
    this.bookmarkService = const BookmarkService(),
    this.categoryService = const LearningCategoryService(),
    this.lessonService = const CommunicationLessonService(),
    this.initialBookmarkedIds,
    this.onToggleBookmark,
  });

  final BookmarkService bookmarkService;
  final LearningCategoryService categoryService;
  final CommunicationLessonService lessonService;
  final Set<String>? initialBookmarkedIds;
  final ValueChanged<String>? onToggleBookmark;

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _bookmarkedIds = {};
  String _query = '';

  @override
  void initState() {
    super.initState();
    if (widget.initialBookmarkedIds != null) {
      _bookmarkedIds.addAll(widget.initialBookmarkedIds!);
    } else {
      _loadBookmarks();
    }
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
    widget.onToggleBookmark?.call(id);
    if (widget.initialBookmarkedIds == null) {
      widget.bookmarkService.saveBookmarkedIds(_bookmarkedIds);
    }
  }

  void _openLesson(LearningCategory category) {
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

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final normalized = _query.trim().toLowerCase();

    final savedCategories = widget.categoryService
        .getAll()
        .where((c) => _bookmarkedIds.contains(c.id))
        .where((c) {
          if (normalized.isEmpty) return true;
          return c.title.toLowerCase().contains(normalized) ||
              c.subtitle.toLowerCase().contains(normalized);
        })
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Bookmarks')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          if (_bookmarkedIds.isNotEmpty) ...[
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search saved topics...',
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
            const SizedBox(height: AppSpacing.md),
          ],
          if (savedCategories.isEmpty)
            AskoraCard(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                children: [
                  Icon(
                    Icons.bookmark_border_rounded,
                    size: 40,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    _bookmarkedIds.isEmpty
                        ? 'No saved topics yet'
                        : 'No matching bookmarks',
                    style: textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _bookmarkedIds.isEmpty
                        ? 'Tap the bookmark icon on any learning category or lesson to save it here.'
                        : 'Try clearing your search query.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            )
          else
            ...savedCategories.map(
              (category) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: LearningCategoryCard(
                  category: category,
                  isBookmarked: true,
                  onToggleBookmark: () => _toggleBookmark(category.id),
                  onTap: () => _openLesson(category),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
