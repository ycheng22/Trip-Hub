import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/save_or_explain.dart';
import '../../../../domain/entities/card_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../domain/entities/card.dart';
import '../../providers/card_controller.dart';
import '../../services/zoned_time_box.dart';
import '../../services/trip_zones.dart';
import '../widgets/time_confirm_switch.dart';
import '../widgets/card_image_strip.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../services/image_compress_service.dart';
import '../../services/image_store.dart';
import '../../../../data/repositories/card_repository_impl.dart' show cardImagesDaoProvider;

class ParkingFormPage extends ConsumerStatefulWidget {
  final String tripId;
  final ParkingCard? existingCard;

  const ParkingFormPage({super.key, required this.tripId, this.existingCard});

  @override
  ConsumerState<ParkingFormPage> createState() => _ParkingFormPageState();
}

class _ParkingFormPageState extends ConsumerState<ParkingFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _lotNameCtrl;
  late TextEditingController _addressCtrl;
  late TextEditingController _spotNumberCtrl;
  late TextEditingController _landmarkCtrl;
  late TextEditingController _dailyRateCtrl;
  String? _shuttleFreq;
  late TextEditingController _shuttlePhoneCtrl;
  late ZonedTimeBox _entryTime;
  bool _timesConfirmed = false;
  late ZonedTimeBox _exitTime;
  late bool _hasShuttle;
  final List<String> _pendingPaths = []; // photos taken before the card has an id

  @override
  void initState() {
    super.initState();
    Future.microtask(_loadZones);
    _lotNameCtrl = TextEditingController(text: widget.existingCard?.lotName ?? '');
    _addressCtrl = TextEditingController(text: widget.existingCard?.address ?? '');
    _spotNumberCtrl = TextEditingController(text: widget.existingCard?.spotNumber ?? '');
    _landmarkCtrl = TextEditingController(text: widget.existingCard?.landmark ?? '');
    _dailyRateCtrl = TextEditingController(
        text: widget.existingCard?.dailyRate != null ? widget.existingCard!.dailyRate.toString() : '');
    _shuttleFreq = shuttleFrequencyLabels.containsKey(widget.existingCard?.shuttleFrequency)
        ? widget.existingCard!.shuttleFrequency
        : null;
    _shuttlePhoneCtrl = TextEditingController(text: widget.existingCard?.shuttlePhone ?? '');
    _entryTime = ZonedTimeBox(widget.existingCard?.entryTime);
    _exitTime = ZonedTimeBox(widget.existingCard?.exitTime);
    _timesConfirmed = (widget.existingCard?.entryTime?.confirmedByUser ?? false) ||
        (widget.existingCard?.exitTime?.confirmedByUser ?? false);
    _hasShuttle = widget.existingCard?.hasShuttle ?? false;
  }

  @override
  void dispose() {
    _lotNameCtrl.dispose();
    _addressCtrl.dispose();
    _spotNumberCtrl.dispose();
    _landmarkCtrl.dispose();
    _dailyRateCtrl.dispose();
    _shuttlePhoneCtrl.dispose();
    _entryTime.dispose();
    _exitTime.dispose();
    super.dispose();
  }

  /// Picks a photo (camera or gallery), stores a compressed copy on this device and links it to the card.
  Future<void> _addPhoto() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Take a photo'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    try {
      final picked = await ImagePicker().pickImage(source: source);
      if (picked == null) return;
      final bytes = await ImageCompressService().compressImage(await picked.readAsBytes());
      final relPath =
          await createImageStore().save(bytes, '${const Uuid().v4()}.jpg', folder: 'card_images');
      final id = widget.existingCard?.id;
      if (id != null && id.isNotEmpty) {
        await ref.read(cardImagesDaoProvider).addImage(id, relPath);
      } else {
        setState(() => _pendingPaths.add(relPath));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not add photo: $e')));
      }
    }
  }

  Future<void> _loadZones() async {
    final zones = await ref.read(tripZonesProvider(widget.tripId).future);
    if (!mounted) return;
    setState(() {
      _entryTime.applyDerived(zones.parkingZone);
      _exitTime.applyDerived(zones.parkingZone);
    });
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      await _loadZones();
      final newCard = ParkingCard(
        id: widget.existingCard?.id ?? '',
        tripId: widget.tripId,
        userId: widget.existingCard?.userId ?? '',
        cardType: 'Parking',
        createdAt: widget.existingCard?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        schemaVersion: 1,
        isDeleted: false,
        lotName: _lotNameCtrl.text.trim(),
        address: _addressCtrl.text.trim(),
        spotNumber: _spotNumberCtrl.text.trim().isEmpty ? null : _spotNumberCtrl.text.trim(),
        landmark: _landmarkCtrl.text.trim().isEmpty ? null : _landmarkCtrl.text.trim(),
        dailyRate: double.tryParse(_dailyRateCtrl.text.trim()),
        hasShuttle: _hasShuttle,
        shuttleFrequency: _shuttleFreq,
        shuttlePhone: _shuttlePhoneCtrl.text.trim().isEmpty ? null : _shuttlePhoneCtrl.text.trim(),
        entryTime: _entryTime.toTriplet(confirmed: _timesConfirmed),
        exitTime: _exitTime.toTriplet(confirmed: _timesConfirmed),
      );

      if (!mounted) return;
      var id = '';
      final saved = await saveOrExplain(context, () async {
        id = await ref.read(cardControllerProvider.notifier).saveParking(widget.tripId, newCard);
      });
      if (!saved || !mounted) return;
      final images = ref.read(cardImagesDaoProvider);
      for (final path in _pendingPaths) {
        await images.addImage(id, path);
      }
      if (mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingCard == null ? 'Add Parking' : 'Edit Parking'),
        actions: [
          if (widget.existingCard != null)
            IconButton(
              icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete Parking?'),
                    content: const Text('Are you sure you want to delete this parking record?'),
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
              controller: _lotNameCtrl,
              decoration: const InputDecoration(
                labelText: 'Lot Name *',
                prefixIcon: Icon(Icons.local_parking),
              ),
              validator: (val) => val == null || val.trim().isEmpty ? 'Please enter parking lot name' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _addressCtrl,
              decoration: const InputDecoration(
                labelText: 'Address',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _spotNumberCtrl,
              decoration: const InputDecoration(
                labelText: 'Spot Number / Section',
                prefixIcon: Icon(Icons.pin_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _landmarkCtrl,
              decoration: const InputDecoration(
                labelText: 'Landmark / Instructions',
                prefixIcon: Icon(Icons.flag_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _dailyRateCtrl,
              decoration: const InputDecoration(
                labelText: 'Daily Rate (\$)',
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _entryTime.ctrl,
              validator: ZonedTimeBox.validate,
              decoration: InputDecoration(
                labelText: _entryTime.label('Entry'),
                prefixIcon: Icon(Icons.access_time),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _exitTime.ctrl,
              validator: ZonedTimeBox.validate,
              decoration: InputDecoration(
                labelText: _exitTime.label('Exit'),
                prefixIcon: Icon(Icons.access_time_filled),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile(
              title: const Text('Airport / Free Shuttle Available'),
              value: _hasShuttle,
              onChanged: (val) => setState(() => _hasShuttle = val),
              secondary: const Icon(Icons.airport_shuttle_outlined),
            ),
            if (_hasShuttle) ...[
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<String>(
                initialValue: _shuttleFreq,
                decoration: const InputDecoration(
                  labelText: 'Shuttle Frequency',
                  prefixIcon: Icon(Icons.schedule),
                ),
                items: [
                  for (final MapEntry(key: value, value: label) in shuttleFrequencyLabels.entries)
                    DropdownMenuItem(value: value, child: Text(label)),
                ],
                onChanged: (v) => setState(() => _shuttleFreq = v),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _shuttlePhoneCtrl,
                decoration: const InputDecoration(
                  labelText: 'Shuttle Dispatch Phone',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            Text('Photos of where you parked', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: AppSpacing.sm),
            CardImageStrip(cardId: widget.existingCard?.id, pendingPaths: _pendingPaths, onAdd: _addPhoto),
            const SizedBox(height: AppSpacing.md),
            TimeConfirmSwitch(value: _timesConfirmed, onChanged: (v) => setState(() => _timesConfirmed = v)),
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: _submit,
              child: const Text('Save Parking'),
            ),
          ],
        ),
      ),
    );
  }
}
