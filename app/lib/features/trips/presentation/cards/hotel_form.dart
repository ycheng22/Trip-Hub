import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/save_or_explain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../domain/entities/card.dart';
import '../../providers/card_controller.dart';
import '../../services/zoned_time_box.dart';
import '../../services/trip_zones.dart';
import '../widgets/time_confirm_switch.dart';

class HotelFormPage extends ConsumerStatefulWidget {
  final String tripId;
  final HotelCard? existingCard;

  const HotelFormPage({super.key, required this.tripId, this.existingCard});

  @override
  ConsumerState<HotelFormPage> createState() => _HotelFormPageState();
}

class _HotelFormPageState extends ConsumerState<HotelFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _addressCtrl;
  late TextEditingController _confirmationCtrl;
  late TextEditingController _phoneCtrl;
  late ZonedTimeBox _checkIn;
  bool _timesConfirmed = false;
  late ZonedTimeBox _checkOut;
  late bool _includesBreakfast;
  late bool _includesParking;

  @override
  void initState() {
    super.initState();
    Future.microtask(_loadZones);
    _nameCtrl = TextEditingController(text: widget.existingCard?.hotelName ?? '');
    _addressCtrl = TextEditingController(text: widget.existingCard?.address ?? '');
    _confirmationCtrl = TextEditingController(text: widget.existingCard?.confirmationCode ?? '');
    _phoneCtrl = TextEditingController(text: widget.existingCard?.phone ?? '');
    _checkIn = ZonedTimeBox(widget.existingCard?.checkInTime);
    _checkOut = ZonedTimeBox(widget.existingCard?.checkOutTime);
    _timesConfirmed = (widget.existingCard?.checkInTime?.confirmedByUser ?? false) ||
        (widget.existingCard?.checkOutTime?.confirmedByUser ?? false);
    _includesBreakfast = widget.existingCard?.includesBreakfast ?? false;
    _includesParking = widget.existingCard?.includesParking ?? false;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    _confirmationCtrl.dispose();
    _phoneCtrl.dispose();
    _checkIn.dispose();
    _checkOut.dispose();
    super.dispose();
  }

  Future<void> _loadZones() async {
    final zones = await ref.read(tripZonesProvider(widget.tripId).future);
    if (!mounted) return;
    setState(() {
      _checkIn.applyDerived(zones.destinationZone);
      _checkOut.applyDerived(zones.destinationZone);
    });
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      await _loadZones();
      final newCard = HotelCard(
        id: widget.existingCard?.id ?? '',
        tripId: widget.tripId,
        userId: widget.existingCard?.userId ?? '',
        cardType: 'Hotel',
        createdAt: widget.existingCard?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        schemaVersion: 1,
        isDeleted: false,
        hotelName: _nameCtrl.text.trim(),
        address: _addressCtrl.text.trim(),
        confirmationCode: _confirmationCtrl.text.trim().isEmpty ? null : _confirmationCtrl.text.trim(),
        phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
        includesBreakfast: _includesBreakfast,
        includesParking: _includesParking,
        checkInTime: _checkIn.toTriplet(confirmed: _timesConfirmed),
        checkOutTime: _checkOut.toTriplet(confirmed: _timesConfirmed),
      );

      if (!mounted) return;
      final saved = await saveOrExplain(
        context,
        () => ref.read(cardControllerProvider.notifier).saveHotel(widget.tripId, newCard),
      );
      if (saved && mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingCard == null ? 'Add Hotel' : 'Edit Hotel'),
        actions: [
          if (widget.existingCard != null)
            IconButton(
              icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete Hotel?'),
                    content: const Text('Are you sure you want to delete this hotel booking?'),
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
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Hotel Name *',
                prefixIcon: Icon(Icons.hotel),
              ),
              validator: (val) => val == null || val.trim().isEmpty ? 'Please enter hotel name' : null,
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
              controller: _confirmationCtrl,
              decoration: const InputDecoration(
                labelText: 'Confirmation Code',
                prefixIcon: Icon(Icons.confirmation_number_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _phoneCtrl,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _checkIn.ctrl,
              validator: ZonedTimeBox.validate,
              decoration: InputDecoration(
                labelText: _checkIn.label('Check-in'),
                prefixIcon: Icon(Icons.login),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _checkOut.ctrl,
              validator: ZonedTimeBox.validate,
              decoration: InputDecoration(
                labelText: _checkOut.label('Check-out'),
                prefixIcon: Icon(Icons.logout),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile(
              title: const Text('Includes Breakfast'),
              value: _includesBreakfast,
              onChanged: (val) => setState(() => _includesBreakfast = val),
              secondary: const Icon(Icons.free_breakfast_outlined),
            ),
            SwitchListTile(
              title: const Text('Includes Parking'),
              value: _includesParking,
              onChanged: (val) => setState(() => _includesParking = val),
              secondary: const Icon(Icons.local_parking_outlined),
            ),
            TimeConfirmSwitch(value: _timesConfirmed, onChanged: (v) => setState(() => _timesConfirmed = v)),
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: _submit,
              child: const Text('Save Hotel'),
            ),
          ],
        ),
      ),
    );
  }
}
