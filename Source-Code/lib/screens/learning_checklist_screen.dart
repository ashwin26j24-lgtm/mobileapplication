import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Interactive offline checklist tracking completed lessons and activities.
class LearningChecklistScreen extends StatefulWidget {
  const LearningChecklistScreen({
    super.key,
    this.service = const ChecklistService(),
  });

  final ChecklistService service;

  @override
  State<LearningChecklistScreen> createState() =>
      _LearningChecklistScreenState();
}

class _LearningChecklistScreenState extends State<LearningChecklistScreen> {
  final Set<String> _completedIds = {};
  ChecklistKind? _filter;

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    final saved = await widget.service.loadCompletedIds();
    if (!mounted) return;
    setState(() {
      _completedIds
        ..clear()
        ..addAll(saved);
    });
  }

  void _toggle(String id) {
    setState(() {
      if (_completedIds.contains(id)) {
        _completedIds.remove(id);
      } else {
        _completedIds.add(id);
      }
    });
    widget.service.saveCompletedIds(_completedIds);
  }

  void _resetAll() {
    setState(_completedIds.clear);
    widget.service.saveCompletedIds(_completedIds);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    const allItems = ChecklistService.defaultItems;
    final total = allItems.length;
    final done = _completedIds.length;
    final ratio = total > 0 ? done / total : 0.0;
    final percent = (ratio * 100).round();

    final visible = _filter == null
        ? allItems
        : allItems.where((item) => item.kind == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Checklist'),
        actions: [
          if (done > 0)
            IconButton(
              tooltip: 'Reset checklist',
              icon: const Icon(Icons.restart_alt_rounded),
              onPressed: _resetAll,
            ),
        ],
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          AskoraCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Checklist Progress', style: textTheme.titleMedium),
                    const Spacer(),
                    Text(
                      '$percent%',
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 8,
                    backgroundColor: colors.primaryContainer,
                    valueColor: AlwaysStoppedAnimation<Color>(colors.secondary),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '$done of $total items completed (saved offline)',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: _filter == null,
                onSelected: (_) => setState(() => _filter = null),
              ),
              ChoiceChip(
                label: const Text('Lessons'),
                selected: _filter == ChecklistKind.lesson,
                onSelected: (_) =>
                    setState(() => _filter = ChecklistKind.lesson),
              ),
              ChoiceChip(
                label: const Text('Activities'),
                selected: _filter == ChecklistKind.activity,
                onSelected: (_) =>
                    setState(() => _filter = ChecklistKind.activity),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...visible.map((item) {
            final isDone = _completedIds.contains(item.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: isDone,
                  activeColor: colors.secondary,
                  onChanged: (_) => _toggle(item.id),
                  title: Text(
                    item.title,
                    style: textTheme.titleSmall?.copyWith(
                      decoration: isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(
                    '${item.kind.label} • ${item.subtitle}',
                    style: textTheme.bodySmall,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
