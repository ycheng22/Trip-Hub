import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../domain/entities/checklist_item.dart';
import '../../../../domain/entities/trip.dart';
import '../../providers/checklist_controller.dart';

/// The trip's checklist: tick, recolor (red/amber/blue notes), add and delete items.
/// A never-customized trip shows the defaults; the first change saves the whole list.
class ChecklistSection extends ConsumerStatefulWidget {
  final Trip trip;

  const ChecklistSection({super.key, required this.trip});

  @override
  ConsumerState<ChecklistSection> createState() => _ChecklistSectionState();
}

class _ChecklistSectionState extends ConsumerState<ChecklistSection> {
  final _addCtrl = TextEditingController();
  List<ChecklistItem>? _optimistic; // shown while a save is in flight
  List<ChecklistItem>? _defaults; // stable ids for the not-yet-saved defaults

  List<ChecklistItem> get _items =>
      _optimistic ?? widget.trip.checklist ?? (_defaults ??= defaultChecklist());

  @override
  void dispose() {
    _addCtrl.dispose();
    super.dispose();
  }

  Future<void> _commit(List<ChecklistItem> next) async {
    setState(() => _optimistic = next);
    try {
      await ref.read(checklistControllerProvider.notifier).save(widget.trip.tripId, next);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not save checklist: $e')));
      }
    } finally {
      if (mounted) setState(() => _optimistic = null);
    }
  }

  ChecklistItem _touch(ChecklistItem i, {bool? done, ChecklistColor? color, bool clearColor = false}) =>
      i.copyWith(
        done: done ?? i.done,
        color: clearColor ? null : (color ?? i.color),
        updatedAt: DateTime.now().toUtc(),
      );

  static ChecklistColor? _nextColor(ChecklistColor? c) => switch (c) {
        null => ChecklistColor.red,
        ChecklistColor.red => ChecklistColor.amber,
        ChecklistColor.amber => ChecklistColor.blue,
        ChecklistColor.blue => null,
      };

  void _add() {
    final text = _addCtrl.text.trim();
    if (text.isEmpty) return;
    if (_items.length >= maxChecklistItems) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('A checklist can have up to $maxChecklistItems items.')));
      return;
    }
    _addCtrl.clear();
    _commit([
      ..._items,
      ChecklistItem(id: const Uuid().v4(), text: text, updatedAt: DateTime.now().toUtc()),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = theme.extension<SemanticColors>()!;
    final items = _items;
    final doneCount = items.where((i) => i.done).length;

    (Color base, Color text) palette(ChecklistColor? c) => switch (c) {
          ChecklistColor.red => (semantic.noteRedBase, semantic.noteRedText),
          ChecklistColor.amber => (semantic.noteAmberBase, semantic.noteAmberText),
          ChecklistColor.blue => (semantic.noteBlueBase, semantic.noteBlueText),
          null => (semantic.notePlainBase, semantic.notePlainText),
        };

    return Card(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: const Border(),
        collapsedShape: const Border(),
        leading: Icon(AppIcons.listChecks, color: theme.colorScheme.secondary),
        title: Text('Checklist', style: theme.textTheme.titleMedium),
        subtitle: Text('$doneCount of ${items.length} done', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        childrenPadding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
        children: [
          for (final item in items)
            Builder(builder: (context) {
              final colors = palette(item.color);
              return Container(
                margin: const EdgeInsets.only(bottom: 5),
                constraints: const BoxConstraints(minHeight: 48),
                decoration: BoxDecoration(
                  color: colors.$1,
                  borderRadius: BorderRadius.circular(AppRadius.row),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: item.done,
                      onChanged: (v) =>
                          _commit([for (final i in items) i.id == item.id ? _touch(i, done: v ?? false) : i]),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          item.text,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.$2,
                            decoration: item.done ? TextDecoration.lineThrough : null,
                            decorationColor: colors.$2,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Change color',
                      visualDensity: VisualDensity.compact,
                      icon: Icon(AppIcons.tag, size: 18, color: colors.$2),
                      onPressed: () {
                        final next = _nextColor(item.color);
                        _commit([
                          for (final i in items)
                            i.id == item.id ? _touch(i, color: next, clearColor: next == null) : i,
                        ]);
                      },
                    ),
                    IconButton(
                      tooltip: 'Delete',
                      visualDensity: VisualDensity.compact,
                      icon: Icon(AppIcons.x, size: 17, color: colors.$2),
                      onPressed: () => _commit([for (final i in items) if (i.id != item.id) i]),
                    ),
                  ],
                ),
              );
            }),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text('Nothing on your list. Add something below.',
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _addCtrl,
                  maxLength: maxChecklistTextLength,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _add(),
                  decoration: const InputDecoration(hintText: 'Add item', counterText: ''),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              IconButton(
                icon: const Icon(AppIcons.plus, size: 20),
                tooltip: 'Add item',
                onPressed: _add,
                style: IconButton.styleFrom(
                  foregroundColor: theme.colorScheme.primary,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  minimumSize: const Size(48, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.row)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
