import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/save_or_explain.dart';
import '../../../../domain/entities/card_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../domain/entities/card.dart';
import '../../providers/card_controller.dart';

class SpotFormPage extends ConsumerStatefulWidget {
  final String tripId;
  final SpotCard? existingCard;

  const SpotFormPage({super.key, required this.tripId, this.existingCard});

  @override
  ConsumerState<SpotFormPage> createState() => _SpotFormPageState();
}

class _SpotFormPageState extends ConsumerState<SpotFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _spotNameCtrl;
  late String? _category;
  late TextEditingController _addressCtrl;
  late TextEditingController _notesCtrl;
  late bool _hasVisited;

  @override
  void initState() {
    super.initState();
    _spotNameCtrl = TextEditingController(text: widget.existingCard?.spotName ?? '');
    final category = widget.existingCard == null ? 'SIGHT' : widget.existingCard!.category;
    _category = spotCategoryLabels.containsKey(category) ? category : null;
    _addressCtrl = TextEditingController(text: widget.existingCard?.address ?? '');
    _notesCtrl = TextEditingController(text: widget.existingCard?.notes ?? '');
    _hasVisited = widget.existingCard?.hasVisited ?? false;
  }

  @override
  void dispose() {
    _spotNameCtrl.dispose();
    _addressCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final newCard = SpotCard(
        id: widget.existingCard?.id ?? '',
        tripId: widget.tripId,
        userId: widget.existingCard?.userId ?? '',
        cardType: 'Spot',
        createdAt: widget.existingCard?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        schemaVersion: 1,
        isDeleted: false,
        spotName: _spotNameCtrl.text.trim(),
        category: _category,
        address: _addressCtrl.text.trim().isEmpty ? null : _addressCtrl.text.trim(),
        notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
        hasVisited: _hasVisited,
      );

      final saved = await saveOrExplain(
        context,
        () => ref.read(cardControllerProvider.notifier).saveSpot(widget.tripId, newCard),
      );
      if (saved && mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingCard == null ? 'Add Spot / Attraction' : 'Edit Spot'),
        actions: [
          if (widget.existingCard != null)
            IconButton(
              icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete Spot?'),
                    content: const Text('Are you sure you want to delete this place/spot?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  if (!context.mounted) return;
                  final deleted = await saveOrExplain(
                    context,
                    () => ref.read(cardControllerProvider.notifier).deleteCard(widget.tripId, widget.existingCard!),
                    fallback: 'Could not delete. Please try again.',
                  );
                  if (deleted && context.mounted) context.pop();
                }
              },
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            TextFormField(
              controller: _spotNameCtrl,
              decoration: const InputDecoration(
                labelText: 'Spot / Place Name *',
                prefixIcon: Icon(Icons.place),
              ),
              validator: (val) => val == null || val.trim().isEmpty ? 'Please enter spot name' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: [
                for (final MapEntry(key: value, value: label) in spotCategoryLabels.entries)
                  DropdownMenuItem(value: value, child: Text(label)),
              ],
              onChanged: (v) => setState(() => _category = v),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _addressCtrl,
              decoration: const InputDecoration(
                labelText: 'Address / Location',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _notesCtrl,
              decoration: const InputDecoration(
                labelText: 'Notes / Tips / Opening hours',
                prefixIcon: Icon(Icons.notes_outlined),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile(
              title: const Text('Mark as Visited'),
              value: _hasVisited,
              onChanged: (val) => setState(() => _hasVisited = val),
              secondary: const Icon(Icons.check_circle_outline),
            ),
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: _submit,
              child: const Text('Save Spot'),
            ),
          ],
        ),
      ),
    );
  }
}
