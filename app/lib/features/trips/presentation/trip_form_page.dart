import '../../../core/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../providers/trip_provider.dart';
import '../../../domain/entities/trip.dart';
import '../../../core/time/time_triplet.dart';
import '../../../core/widgets/save_or_explain.dart';

class TripFormPage extends ConsumerStatefulWidget {
  final Trip? existingTrip;

  const TripFormPage({super.key, this.existingTrip});

  @override
  ConsumerState<TripFormPage> createState() => _TripFormPageState();
}

class _TripFormPageState extends ConsumerState<TripFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _destCtrl;
  DateTime? _departureDate;
  DateTime? _arrivalDate;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existingTrip?.name ?? '');
    _destCtrl = TextEditingController(text: widget.existingTrip?.destination ?? '');
    _departureDate = widget.existingTrip?.departureTime?.utcInstant.toLocal();
    _arrivalDate = widget.existingTrip?.arrivalTime?.utcInstant.toLocal();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _destCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDepartureDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _departureDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2040),
    );
    if (picked != null) {
      setState(() {
        _departureDate = picked;
        if (_arrivalDate != null && _arrivalDate!.isBefore(picked)) {
          _arrivalDate = picked;
        }
      });
    }
  }

  Future<void> _pickArrivalDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _arrivalDate ?? _departureDate ?? DateTime.now(),
      firstDate: _departureDate ?? DateTime(2020),
      lastDate: DateTime(2040),
    );
    if (picked != null) {
      setState(() {
        _arrivalDate = picked;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final depTriplet = _departureDate != null
        ? TimeTriplet(
            utcInstant: _departureDate!.toUtc(),
            ianaTimeZone: 'UTC',
            rawLocalText: DateFormat('yyyy-MM-dd').format(_departureDate!),
          )
        : null;

    final arrTriplet = _arrivalDate != null
        ? TimeTriplet(
            utcInstant: _arrivalDate!.toUtc(),
            ianaTimeZone: 'UTC',
            rawLocalText: DateFormat('yyyy-MM-dd').format(_arrivalDate!),
          )
        : null;

    final saved = await saveOrExplain(context, () async {
      if (widget.existingTrip == null) {
        await ref.read(tripControllerProvider.notifier).createTrip(
          name: _nameCtrl.text.trim(),
          destination: _destCtrl.text.trim(),
          departureTime: depTriplet,
          arrivalTime: arrTriplet,
        );
      } else {
        await ref.read(tripControllerProvider.notifier).updateTrip(
          widget.existingTrip!.tripId,
          name: _nameCtrl.text.trim(),
          destination: _destCtrl.text.trim(),
          departureTime: depTriplet,
          arrivalTime: arrTriplet,
        );
      }
    });

    if (saved && mounted) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLoading = ref.watch(tripControllerProvider).isLoading;
    final dateFmt = DateFormat('MMM dd, yyyy');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingTrip == null ? 'New Trip' : 'Edit Trip'),
        actions: [
          if (widget.existingTrip != null)
            IconButton(
              icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete Trip?'),
                    content: const Text('Are you sure you want to delete this trip and all its items?'),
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
                    () => ref.read(tripControllerProvider.notifier).deleteTrip(widget.existingTrip!.tripId),
                    fallback: 'Could not delete. Please try again.',
                  );
                  if (deleted && context.mounted) context.go('/');
                }
              },
            ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  TextFormField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Trip Name *',
                      prefixIcon: Icon(Icons.card_travel),
                      hintText: 'e.g. Summer Vacation, Tokyo Tech Tour',
                    ),
                    validator: (val) => val == null || val.trim().isEmpty ? 'Please enter a trip name' : null,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextFormField(
                    controller: _destCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Destination *',
                      prefixIcon: Icon(Icons.location_on_outlined),
                      hintText: 'e.g. Tokyo, Japan / Paris, France',
                    ),
                    validator: (val) => val == null || val.trim().isEmpty ? 'Please enter a destination' : null,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Trip Dates (Optional)', style: theme.textTheme.titleSmall),
                          const SizedBox(height: AppSpacing.sm),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.flight_takeoff),
                            title: const Text('Departure Date'),
                            subtitle: Text(_departureDate != null ? dateFmt.format(_departureDate!) : 'Not set'),
                            trailing: _departureDate != null
                                ? IconButton(
                                    icon: const Icon(Icons.clear, size: 20),
                                    onPressed: () => setState(() => _departureDate = null),
                                  )
                                : const Icon(Icons.calendar_today, size: 20),
                            onTap: _pickDepartureDate,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.flight_land),
                            title: const Text('Return / End Date'),
                            subtitle: Text(_arrivalDate != null ? dateFmt.format(_arrivalDate!) : 'Not set'),
                            trailing: _arrivalDate != null
                                ? IconButton(
                                    icon: const Icon(Icons.clear, size: 20),
                                    onPressed: () => setState(() => _arrivalDate = null),
                                  )
                                : const Icon(Icons.calendar_today, size: 20),
                            onTap: _pickArrivalDate,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  FilledButton(
                    onPressed: _save,
                    child: Text(widget.existingTrip == null ? 'Create Trip' : 'Save Changes'),
                  ),
                ],
              ),
            ),
    );
  }
}
