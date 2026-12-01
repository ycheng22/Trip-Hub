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

class CarRentalFormPage extends ConsumerStatefulWidget {
  final String tripId;
  final CarRentalCard? existingCard;

  const CarRentalFormPage({super.key, required this.tripId, this.existingCard});

  @override
  ConsumerState<CarRentalFormPage> createState() => _CarRentalFormPageState();
}

class _CarRentalFormPageState extends ConsumerState<CarRentalFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _companyCtrl;
  late TextEditingController _pickupAddressCtrl;
  late TextEditingController _returnAddressCtrl;
  late TextEditingController _confirmationCtrl;
  late TextEditingController _carTypeCtrl;
  late TextEditingController _phoneCtrl;
  late ZonedTimeBox _pickupTime;
  bool _timesConfirmed = false;
  late ZonedTimeBox _returnTime;

  @override
  void initState() {
    super.initState();
    Future.microtask(_loadZones);
    _companyCtrl = TextEditingController(text: widget.existingCard?.company ?? '');
    _pickupAddressCtrl = TextEditingController(text: widget.existingCard?.pickupAddress ?? '');
    _returnAddressCtrl = TextEditingController(text: widget.existingCard?.returnAddress ?? '');
    _confirmationCtrl = TextEditingController(text: widget.existingCard?.confirmationCode ?? '');
    _carTypeCtrl = TextEditingController(text: widget.existingCard?.carType ?? '');
    _phoneCtrl = TextEditingController(text: widget.existingCard?.phone ?? '');
    _pickupTime = ZonedTimeBox(widget.existingCard?.pickupTime);
    _returnTime = ZonedTimeBox(widget.existingCard?.returnTime);
    _timesConfirmed = (widget.existingCard?.pickupTime?.confirmedByUser ?? false) ||
        (widget.existingCard?.returnTime?.confirmedByUser ?? false);
  }

  @override
  void dispose() {
    _companyCtrl.dispose();
    _pickupAddressCtrl.dispose();
    _returnAddressCtrl.dispose();
    _confirmationCtrl.dispose();
    _carTypeCtrl.dispose();
    _phoneCtrl.dispose();
    _pickupTime.dispose();
    _returnTime.dispose();
    super.dispose();
  }

  Future<void> _loadZones() async {
    final zones = await ref.read(tripZonesProvider(widget.tripId).future);
    if (!mounted) return;
    setState(() {
      _pickupTime.applyDerived(zones.destinationZone);
      _returnTime.applyDerived(zones.destinationZone);
    });
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      await _loadZones();
      final newCard = CarRentalCard(
        id: widget.existingCard?.id ?? '',
        tripId: widget.tripId,
        userId: widget.existingCard?.userId ?? '',
        cardType: 'CarRental',
        createdAt: widget.existingCard?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        schemaVersion: 1,
        isDeleted: false,
        company: _companyCtrl.text.trim(),
        pickupAddress: _pickupAddressCtrl.text.trim(),
        returnAddress: _returnAddressCtrl.text.trim().isEmpty ? null : _returnAddressCtrl.text.trim(),
        confirmationCode: _confirmationCtrl.text.trim().isEmpty ? null : _confirmationCtrl.text.trim(),
        carType: _carTypeCtrl.text.trim().isEmpty ? null : _carTypeCtrl.text.trim(),
        phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
        pickupTime: _pickupTime.toTriplet(confirmed: _timesConfirmed),
        returnTime: _returnTime.toTriplet(confirmed: _timesConfirmed),
      );

      if (!mounted) return;
      final saved = await saveOrExplain(
        context,
        () => ref.read(cardControllerProvider.notifier).saveCarRental(widget.tripId, newCard),
      );
      if (saved && mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingCard == null ? 'Add Car Rental' : 'Edit Car Rental'),
        actions: [
          if (widget.existingCard != null)
            IconButton(
              icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete Car Rental?'),
                    content: const Text('Are you sure you want to delete this car rental reservation?'),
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
              controller: _companyCtrl,
              decoration: const InputDecoration(
                labelText: 'Rental Company *',
                prefixIcon: Icon(Icons.car_rental),
              ),
              validator: (val) => val == null || val.trim().isEmpty ? 'Please enter company name' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _pickupAddressCtrl,
              decoration: const InputDecoration(
                labelText: 'Pickup Address',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _returnAddressCtrl,
              decoration: const InputDecoration(
                labelText: 'Return Address',
                prefixIcon: Icon(Icons.location_city_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _carTypeCtrl,
              decoration: const InputDecoration(
                labelText: 'Car Type / Model (e.g. SUV, Sedan)',
                prefixIcon: Icon(Icons.directions_car_outlined),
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
              controller: _pickupTime.ctrl,
              validator: ZonedTimeBox.validate,
              decoration: InputDecoration(
                labelText: _pickupTime.label('Pickup'),
                prefixIcon: Icon(Icons.access_time),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _returnTime.ctrl,
              validator: ZonedTimeBox.validate,
              decoration: InputDecoration(
                labelText: _returnTime.label('Return'),
                prefixIcon: Icon(Icons.access_time_filled),
              ),
            ),
            TimeConfirmSwitch(value: _timesConfirmed, onChanged: (v) => setState(() => _timesConfirmed = v)),
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: _submit,
              child: const Text('Save Car Rental'),
            ),
          ],
        ),
      ),
    );
  }
}
