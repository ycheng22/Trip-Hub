import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/elements.dart';
import '../../../../core/widgets/save_or_explain.dart';
import '../../../../core/api_error.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../domain/entities/card.dart';
import '../../providers/card_controller.dart';
import '../../../demo/demo_provider.dart';
import '../../../demo/sample_ticket.dart';
import '../../providers/extraction_provider.dart';
import '../../../../data/remote/dto/extraction_dto.dart' show ResolvedTimeDto;
import '../../../../data/repositories/card_repository_impl.dart' show cardImagesDaoProvider;
import '../widgets/card_image_gallery.dart';
import '../widgets/time_confirm_switch.dart';
import '../../../../core/time/time_triplet.dart';
import '../../../../core/time/zoned_time.dart';
import '../../providers/external_data_provider.dart' show airportsProvider;

class FlightFormPage extends ConsumerStatefulWidget {
  final String tripId;
  final FlightCard? existingCard;

  const FlightFormPage({super.key, required this.tripId, this.existingCard});

  @override
  ConsumerState<FlightFormPage> createState() => _FlightFormPageState();
}

class _FlightFormPageState extends ConsumerState<FlightFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Primary (Departure / Outbound) flight controllers
  late TextEditingController _airlineController;
  late TextEditingController _flightNumberController;
  late TextEditingController _depAirportController;
  late TextEditingController _arrAirportController;
  late TextEditingController _depTimeController;
  late TextEditingController _arrTimeController;
  late TextEditingController _confCodeController;
  String _direction = 'DEPARTURE';

  // Return flight controllers (for dual-flight / round-trip scans)
  bool _isDualFlightMode = false;
  late TextEditingController _retAirlineController;
  late TextEditingController _retFlightNumberController;
  late TextEditingController _retDepAirportController;
  late TextEditingController _retArrAirportController;
  late TextEditingController _retDepTimeController;
  late TextEditingController _retArrTimeController;
  late TextEditingController _retConfCodeController;

  // Stored relative image path from extraction
  String? _scannedImagePath;

  /// Reminders only fire for confirmed times; scans and new cards start unconfirmed.
  bool _timesConfirmed = false;

  /// Turns on the bag drop deadline and its reminder.
  bool _hasCheckedBag = false;

  @override
  void initState() {
    super.initState();
    final card = widget.existingCard;
    _direction = card?.direction ?? 'DEPARTURE';
    _airlineController = TextEditingController(text: card?.airline ?? '');
    _flightNumberController = TextEditingController(text: card?.flightNumber ?? '');
    _depAirportController = TextEditingController(text: card?.departureAirport ?? '');
    _arrAirportController = TextEditingController(text: card?.arrivalAirport ?? '');
    _depTimeController = TextEditingController(text: _localText(card?.scheduledDeparture));
    _arrTimeController = TextEditingController(text: _localText(card?.scheduledArrival));
    if (card?.scheduledDeparture != null) _zoneHints[_depTimeController] = card!.scheduledDeparture!.ianaTimeZone;
    if (card?.scheduledArrival != null) _zoneHints[_arrTimeController] = card!.scheduledArrival!.ianaTimeZone;
    _confCodeController = TextEditingController(text: card?.confirmationCode ?? '');
    _timesConfirmed = (card?.scheduledDeparture?.confirmedByUser ?? false) ||
        (card?.scheduledArrival?.confirmedByUser ?? false);
    _hasCheckedBag = card?.hasCheckedBag ?? false;

    // Return flight controllers
    _retAirlineController = TextEditingController();
    _retFlightNumberController = TextEditingController();
    _retDepAirportController = TextEditingController();
    _retArrAirportController = TextEditingController();
    _retDepTimeController = TextEditingController();
    _retArrTimeController = TextEditingController();
    _retConfCodeController = TextEditingController();

    // Cards saved before time zones were resolved carry 'UTC'; show them in the airport's own zone.
    if (card != null) Future.microtask(_relabelLegacyUtcTimes);
  }

  /// Time zone hint per time box (from the scan or the saved card); the airport's zone wins at save time.
  final Map<TextEditingController, String> _zoneHints = {};

  static String _localText(TimeTriplet? t) => t == null ? '' : formatLocalTime(t.utcInstant, t.ianaTimeZone);

  Future<String?> _zoneForAirport(String code) async {
    final c = code.trim().toUpperCase();
    if (c.isEmpty) return null;
    try {
      final airports = await ref.read(airportsProvider(c).future);
      return airports.firstOrNull?.ianaTimeZone;
    } catch (_) {
      return null;
    }
  }

  Future<void> _relabelLegacyUtcTimes() async {
    final card = widget.existingCard;
    if (card == null) return;
    Future<void> relabel(TimeTriplet? t, TextEditingController ctrl, String airport) async {
      if (t == null || t.ianaTimeZone != 'UTC') return;
      final zone = await _zoneForAirport(airport);
      if (zone == null || !mounted) return;
      _zoneHints[ctrl] = zone;
      setState(() => ctrl.text = formatLocalTime(t.utcInstant, zone));
    }

    await relabel(card.scheduledDeparture, _depTimeController, card.departureAirport ?? '');
    await relabel(card.scheduledArrival, _arrTimeController, card.arrivalAirport ?? '');
  }

  @override
  void dispose() {
    _airlineController.dispose();
    _flightNumberController.dispose();
    _depAirportController.dispose();
    _arrAirportController.dispose();
    _depTimeController.dispose();
    _arrTimeController.dispose();
    _confCodeController.dispose();

    _retAirlineController.dispose();
    _retFlightNumberController.dispose();
    _retDepAirportController.dispose();
    _retArrAirportController.dispose();
    _retDepTimeController.dispose();
    _retArrTimeController.dispose();
    _retConfCodeController.dispose();
    super.dispose();
  }

  /// Typed text is wall-clock time at [airport]; resolves that airport's zone and converts to UTC.
  Future<TimeTriplet?> _toTriplet(TextEditingController ctrl, String airport) async {
    final text = ctrl.text.trim();
    if (text.isEmpty) return null;
    final zone = await _zoneForAirport(airport) ?? _zoneHints[ctrl] ?? 'UTC';
    final utc = parseLocalTime(text, zone);
    if (utc == null) return null;
    return TimeTriplet(utcInstant: utc, ianaTimeZone: zone, rawLocalText: text, confirmedByUser: _timesConfirmed);
  }

  bool _isSaving = false;

  /// Desktop browsers have no camera capture.
  static bool get _hasCamera =>
      !kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  /// Links the scanned ticket image (device-local) to the saved card(s) for the Original tab.
  Future<void> _recordScannedImage(List<String> cardIds) async {
    final path = _scannedImagePath;
    if (path == null) return;
    final dao = ref.read(cardImagesDaoProvider);
    for (final id in cardIds) {
      if (id.isNotEmpty) await dao.addImage(id, path);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() => _isSaving = true);
    final now = DateTime.now();

    try {
      if (_isDualFlightMode) {
        // 1. Create Outbound / Departure Flight Card
        final depCard = FlightCard(
          id: widget.existingCard?.id ?? '',
          tripId: widget.tripId,
          userId: widget.existingCard?.userId ?? '',
          cardType: 'Flight',
          direction: 'DEPARTURE',
          createdAt: widget.existingCard?.createdAt ?? now,
          updatedAt: now,
          schemaVersion: 1,
          isDeleted: false,
          airline: _airlineController.text.trim(),
          flightNumber: _flightNumberController.text.trim(),
          departureAirport: _depAirportController.text.trim(),
          arrivalAirport: _arrAirportController.text.trim(),
          confirmationCode: _confCodeController.text.trim().isNotEmpty ? _confCodeController.text.trim() : null,
          scheduledDeparture: await _toTriplet(_depTimeController, _depAirportController.text),
          scheduledArrival: await _toTriplet(_arrTimeController, _arrAirportController.text),
          hasCheckedBag: _hasCheckedBag,
        );

        // 2. Create Inbound / Return Flight Card
        final retAirline = _retAirlineController.text.trim().isNotEmpty
            ? _retAirlineController.text.trim()
            : _airlineController.text.trim();
        final retConfCode = _retConfCodeController.text.trim().isNotEmpty
            ? _retConfCodeController.text.trim()
            : _confCodeController.text.trim();

        final retCard = FlightCard(
          id: '',
          tripId: widget.tripId,
          userId: widget.existingCard?.userId ?? '',
          cardType: 'Flight',
          direction: 'RETURN',
          createdAt: now.add(const Duration(milliseconds: 100)),
          updatedAt: now,
          schemaVersion: 1,
          isDeleted: false,
          airline: retAirline,
          flightNumber: _retFlightNumberController.text.trim(),
          departureAirport: _retDepAirportController.text.trim(),
          arrivalAirport: _retArrAirportController.text.trim(),
          confirmationCode: retConfCode.isNotEmpty ? retConfCode : null,
          scheduledDeparture: await _toTriplet(_retDepTimeController, _retDepAirportController.text),
          scheduledArrival: await _toTriplet(_retArrTimeController, _retArrAirportController.text),
          hasCheckedBag: _hasCheckedBag,
        );

        // Save both cards
        final depId = await ref.read(cardControllerProvider.notifier).saveFlight(widget.tripId, depCard);
        final retId = await ref.read(cardControllerProvider.notifier).saveFlight(widget.tripId, retCard);
        await _recordScannedImage([depId, retId]);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('2 flights (Departure + Return) added to trip!')),
          );
          context.pop();
        }
      } else {
        // Single flight save. An edit starts from the saved card so fields this form doesn't show
        // (terminal, gate, seat, boarding group, passengers) are kept.
        final base = widget.existingCard ??
            FlightCard(
              id: '',
              tripId: widget.tripId,
              userId: '',
              cardType: 'Flight',
              createdAt: now,
              updatedAt: now,
              schemaVersion: 1,
              isDeleted: false,
            );
        final newCard = base.copyWith(
          tripId: widget.tripId,
          direction: _direction,
          updatedAt: now,
          isDeleted: false,
          hasCheckedBag: _hasCheckedBag,
          airline: _airlineController.text.trim(),
          flightNumber: _flightNumberController.text.trim(),
          departureAirport: _depAirportController.text.trim(),
          arrivalAirport: _arrAirportController.text.trim(),
          confirmationCode: _confCodeController.text.trim().isNotEmpty ? _confCodeController.text.trim() : null,
          scheduledDeparture: await _toTriplet(_depTimeController, _depAirportController.text),
          scheduledArrival: await _toTriplet(_arrTimeController, _arrAirportController.text),
        );

        final savedId = await ref.read(cardControllerProvider.notifier).saveFlight(widget.tripId, newCard);
        await _recordScannedImage([savedId]);
        if (mounted) context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(apiErrorMessage(e, fallback: 'Could not save. Please try again.')),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _onScanSuccess(ExtractionState state) {
    if (state.result == null) return;
    final res = state.result!;
    final flights = res.flights;

    setState(() {
      _scannedImagePath = state.relativeImagePath;

      // Check if multiple flight segments were extracted
      if (flights != null && flights.length > 1) {
        _isDualFlightMode = true;

        // Flight 0: Outbound / Departure
        final f1 = flights[0];
        _direction = f1.direction?.value ?? 'DEPARTURE';
        if (f1.airline?.value != null) _airlineController.text = f1.airline!.value!;
        if (f1.flightNumber?.value != null) _flightNumberController.text = f1.flightNumber!.value!;
        if (f1.departureAirportIata?.value != null) _depAirportController.text = f1.departureAirportIata!.value!;
        if (f1.arrivalAirportIata?.value != null) _arrAirportController.text = f1.arrivalAirportIata!.value!;
        if (f1.confirmationCode?.value != null) _confCodeController.text = f1.confirmationCode!.value!;
        _fillTime(_depTimeController, f1.resolvedDepartureTime);
        _fillTime(_arrTimeController, f1.resolvedArrivalTime);

        // Flight 1: Inbound / Return
        final f2 = flights[1];
        if (f2.airline?.value != null) {
          _retAirlineController.text = f2.airline!.value!;
        } else {
          _retAirlineController.text = _airlineController.text;
        }
        if (f2.flightNumber?.value != null) _retFlightNumberController.text = f2.flightNumber!.value!;
        if (f2.departureAirportIata?.value != null) _retDepAirportController.text = f2.departureAirportIata!.value!;
        if (f2.arrivalAirportIata?.value != null) _retArrAirportController.text = f2.arrivalAirportIata!.value!;
        if (f2.confirmationCode?.value != null) {
          _retConfCodeController.text = f2.confirmationCode!.value!;
        } else {
          _retConfCodeController.text = _confCodeController.text;
        }
        _fillTime(_retDepTimeController, f2.resolvedDepartureTime);
        _fillTime(_retArrTimeController, f2.resolvedArrivalTime);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Extracted 2 flights (Departure + Return) from screenshot!')),
        );
      } else {
        // Single flight
        _isDualFlightMode = false;
        if (res.direction?.value != null) _direction = res.direction!.value!;
        if (res.airline?.value != null) _airlineController.text = res.airline!.value!;
        if (res.flightNumber?.value != null) _flightNumberController.text = res.flightNumber!.value!;
        if (res.departureAirportIata?.value != null) _depAirportController.text = res.departureAirportIata!.value!;
        if (res.arrivalAirportIata?.value != null) _arrAirportController.text = res.arrivalAirportIata!.value!;
        if (res.confirmationCode?.value != null) _confCodeController.text = res.confirmationCode!.value!;
        _fillTime(_depTimeController, res.resolvedDepartureTime);
        _fillTime(_arrTimeController, res.resolvedArrivalTime);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Extracted flight data successfully!')),
        );
      }
    });
  }

  static String? _timeValidator(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return parseLocalTime(v, 'UTC') == null ? 'Use YYYY-MM-DD HH:MM (airport local time)' : null;
  }

  /// Shows a scanned time as the airport's local wall-clock time and remembers its zone.
  void _fillTime(TextEditingController ctrl, ResolvedTimeDto? t) {
    final utc = t?.utcInstant;
    if (utc == null) return;
    final zone = t?.ianaTimeZone ?? 'UTC';
    _zoneHints[ctrl] = zone;
    ctrl.text = formatLocalTime(utc, zone);
  }

  /// Amber = filled by AI; a helper line marks a time to verify or a value the scan could not read.
  InputDecoration _buildDeco(
    SemanticColors semantic, {
    bool isPendingConfirm = false,
    bool isTimeUnconfirmed = false,
    bool isDataUnavailable = false,
    String? hint,
  }) {
    Widget mark(IconData icon, Color color) => Icon(icon, size: 18, color: color);
    if (isDataUnavailable) {
      return InputDecoration(
        hintText: hint,
        suffixIcon: mark(AppIcons.circleAlert, semantic.dataUnavailable),
        helperText: 'Data unavailable',
        helperStyle: TextStyle(color: semantic.dataUnavailable),
      );
    }
    if (!isTimeUnconfirmed && !isPendingConfirm) return InputDecoration(hintText: hint);
    return InputDecoration(
      hintText: hint,
      fillColor: semantic.pendingConfirmBase,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        borderSide: BorderSide(color: semantic.pendingConfirmBorder),
      ),
      suffixIcon: isTimeUnconfirmed ? mark(AppIcons.circleQuestionMark, semantic.pendingConfirmHighlight) : null,
      helperText: isTimeUnconfirmed ? 'Please verify this time' : null,
      helperStyle: TextStyle(color: semantic.pendingConfirmHighlight),
    );
  }

  /// Edit mode gets Details | Original tabs; create mode is just the form.
  Widget _wrapWithImageTab(Widget form) {
    final existing = widget.existingCard;
    if (existing == null) return form;
    return TabBarView(children: [form, CardImageGallery(cardId: existing.id)]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = theme.extension<SemanticColors>()!;

    ref.listen<ExtractionState>(extractionProvider, (previous, next) {
      if (previous?.status != ExtractionStateStatus.success && next.status == ExtractionStateStatus.success) {
        _onScanSuccess(next);
      } else if (previous?.status != ExtractionStateStatus.failure && next.status == ExtractionStateStatus.failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.errorMessage ?? 'Could not read the ticket.')),
        );
      }
    });

    final extractState = ref.watch(extractionProvider);
    final isLoading = extractState.status == ExtractionStateStatus.loading;
    final res = extractState.result;
    final hasAiResult = res != null;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existingCard == null
              ? (_isDualFlightMode ? 'Add round-trip flights' : 'Add flight')
              : 'Edit flight',
        ),
        actions: [
          if (widget.existingCard != null)
            IconButton(
              icon: Icon(AppIcons.trash2, color: theme.colorScheme.error),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete flight?'),
                    content: const Text('Are you sure you want to delete this flight?'),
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
        bottom: widget.existingCard != null
            ? const TabBar(tabs: [Tab(text: 'Details'), Tab(text: 'Original')])
            : null,
      ),
      body: _wrapWithImageTab(Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            // AI Scan Section (Only when creating new)
            if (widget.existingCard == null) ...[
              Card(
                color: theme.colorScheme.secondaryContainer,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(AppIcons.sparkle, color: theme.colorScheme.primary, size: 21),
                          const SizedBox(width: 10),
                          Text('Auto-fill with AI scan', style: theme.textTheme.titleMedium),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Upload a ticket screenshot (single or round-trip). AI will extract both departure and return flights.',
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          if (_hasCamera) ...[
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      ref.read(extractionProvider.notifier).extractFromCameraOrGallery(
                                            widget.tripId,
                                            'Flight',
                                            true,
                                          );
                                    },
                              icon: const Icon(AppIcons.camera),
                              label: const Text('Camera'),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          ],
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      ref.read(extractionProvider.notifier).extractFromCameraOrGallery(
                                            widget.tripId,
                                            'Flight',
                                            false,
                                          );
                                    },
                              icon: const Icon(AppIcons.image),
                              label: const Text('Gallery'),
                            ),
                          ),
                        ],
                      ),
                      if (ref.watch(isDemoProvider))
                        TextButton.icon(
                          onPressed: isLoading
                              ? null
                              : () async {
                                  final png = await pickSampleTicket(context);
                                  if (png == null || !mounted) return;
                                  await ref
                                      .read(extractionProvider.notifier)
                                      .extractFromBytes(widget.tripId, 'Flight', png);
                                },
                          icon: const Icon(AppIcons.ticket),
                          label: const Text('Try with a sample ticket'),
                        ),
                      if (isLoading)
                        const Padding(
                          padding: EdgeInsets.only(top: AppSpacing.lg),
                          child: LinearProgressIndicator(),
                        ),
                      if (_scannedImagePath != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Chip(
                              avatar: Icon(AppIcons.circleCheckBig, color: semantic.statusNormal, size: 16),
                              label: Text(_isDualFlightMode ? 'Round-trip ticket scanned' : 'Boarding pass scanned'),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],

            // Dual-Flight Mode Header Banner
            if (_isDualFlightMode) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.row),
                ),
                child: Row(
                  children: [
                    Icon(AppIcons.arrowLeftRight, size: 20, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '2 flight cards will be created in your trip',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.onPrimaryContainer, fontWeight: FontWeight.w600),
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _isDualFlightMode = false),
                      child: const Text('Single flight'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],

            // Single Flight Direction Switcher (when not in dual mode and creating)
            if (!_isDualFlightMode && widget.existingCard == null) ...[
              Row(
                children: [
                  Expanded(
                    child: SegmentedToggle<String>(
                      segments: const [
                        ('DEPARTURE', 'Outbound', AppIcons.planeTakeoff),
                        ('RETURN', 'Return', AppIcons.planeLanding),
                      ],
                      selected: _direction,
                      onChanged: (val) => setState(() => _direction = val),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.outlined(
                    tooltip: 'Add return flight form',
                    icon: Icon(AppIcons.plus, size: 20, color: theme.colorScheme.primary),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(52, 52),
                      backgroundColor: theme.colorScheme.surface,
                      side: BorderSide(color: theme.colorScheme.outline),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.button)),
                    ),
                    onPressed: () => setState(() => _isDualFlightMode = true),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
            ],

            // Section 1: Departure / Outbound Flight
            _buildFlightSection(
              title: _isDualFlightMode ? 'Flight 1: departure (outbound)' : 'Flight details',
              airlineCtrl: _airlineController,
              flightNumCtrl: _flightNumberController,
              depAirportCtrl: _depAirportController,
              arrAirportCtrl: _arrAirportController,
              depTimeCtrl: _depTimeController,
              arrTimeCtrl: _arrTimeController,
              confCodeCtrl: _confCodeController,
              semantic: semantic,
              hasAiResult: hasAiResult,
              res: res,
              isLoading: isLoading,
            ),

            // Section 2: Return / Inbound Flight (if dual mode)
            if (_isDualFlightMode) ...[
              const SizedBox(height: AppSpacing.xl),
              _buildFlightSection(
                title: 'Flight 2: return (inbound)',
                airlineCtrl: _retAirlineController,
                flightNumCtrl: _retFlightNumberController,
                depAirportCtrl: _retDepAirportController,
                arrAirportCtrl: _retArrAirportController,
                depTimeCtrl: _retDepTimeController,
                arrTimeCtrl: _retArrTimeController,
                confCodeCtrl: _retConfCodeController,
                semantic: semantic,
                hasAiResult: hasAiResult,
                res: (res?.flights != null && res!.flights!.length > 1) ? res.flights![1] : res,
                isLoading: isLoading,
                isReturnSection: true,
              ),
            ],

            const SizedBox(height: AppSpacing.xl),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Checked bag'),
              subtitle: const Text('Adds the bag drop deadline and a reminder.'),
              value: _hasCheckedBag,
              onChanged: (v) => setState(() => _hasCheckedBag = v),
            ),
            TimeConfirmSwitch(value: _timesConfirmed, onChanged: (v) => setState(() => _timesConfirmed = v)),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: (_isSaving || isLoading) ? null : _submit,
              icon: _isSaving
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.onPrimary),
                    )
                  : _isDualFlightMode ? const Icon(AppIcons.checkCheck) : null,
              label: Text(
                _isSaving
                    ? 'Saving flights…'
                    : (_isDualFlightMode ? 'Save both flights to trip (2 cards)' : 'Save flight'),
              ),
            ),
          ],
        ),
      )),
    ),
    );
  }

  Widget _buildFlightSection({
    required String title,
    required TextEditingController airlineCtrl,
    required TextEditingController flightNumCtrl,
    required TextEditingController depAirportCtrl,
    required TextEditingController arrAirportCtrl,
    required TextEditingController depTimeCtrl,
    required TextEditingController arrTimeCtrl,
    required TextEditingController confCodeCtrl,
    required SemanticColors semantic,
    required bool hasAiResult,
    required dynamic res,
    required bool isLoading,
    bool isReturnSection = false,
  }) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: Text(title, style: theme.textTheme.titleMedium)),
                if (isReturnSection)
                  IconButton(
                    icon: const Icon(AppIcons.x, size: 18),
                    tooltip: 'Remove return flight',
                    onPressed: () => setState(() => _isDualFlightMode = false),
                  ),
              ],
            ),
            if (hasAiResult)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Row(
                  children: [
                    Icon(AppIcons.sparkle, size: 16, color: semantic.pendingConfirmHighlight),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Amber fields were filled by AI. Please check them.',
                        style: theme.textTheme.bodySmall?.copyWith(color: semantic.pendingConfirmHighlight),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: LabeledField(
                    'Airline',
                    child: TextFormField(
                      controller: airlineCtrl,
                      decoration: _buildDeco(
                        semantic,
                        isPendingConfirm: hasAiResult && res?.airline?.value != null,
                        isDataUnavailable: hasAiResult && res?.airline?.value == null,
                      ),
                      enabled: !isLoading,
                      validator: (val) => (val == null || val.trim().isEmpty) ? 'Required' : null,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: LabeledField(
                    'Flight number',
                    child: TextFormField(
                      controller: flightNumCtrl,
                      decoration: _buildDeco(
                        semantic,
                        isPendingConfirm: hasAiResult && res?.flightNumber?.value != null,
                        isDataUnavailable: hasAiResult && res?.flightNumber?.value == null,
                      ),
                      enabled: !isLoading,
                      validator: (val) => (val == null || val.trim().isEmpty) ? 'Required' : null,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: LabeledField(
                    'From (airport)',
                    child: TextFormField(
                      controller: depAirportCtrl,
                      decoration: _buildDeco(
                        semantic,
                        isPendingConfirm: hasAiResult && res?.departureAirportIata?.value != null,
                        isDataUnavailable: hasAiResult && res?.departureAirportIata?.value == null,
                      ),
                      enabled: !isLoading,
                      validator: (val) => (val == null || val.trim().isEmpty) ? 'Required' : null,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: LabeledField(
                    'To (airport)',
                    child: TextFormField(
                      controller: arrAirportCtrl,
                      decoration: _buildDeco(
                        semantic,
                        isPendingConfirm: hasAiResult && res?.arrivalAirportIata?.value != null,
                        isDataUnavailable: hasAiResult && res?.arrivalAirportIata?.value == null,
                      ),
                      enabled: !isLoading,
                      validator: (val) => (val == null || val.trim().isEmpty) ? 'Required' : null,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            LabeledField(
              'Departure, airport local time',
              child: TextFormField(
                controller: depTimeCtrl,
                decoration: _buildDeco(
                  semantic,
                  hint: 'e.g. 2026-08-20 14:30',
                  isPendingConfirm: hasAiResult && res?.resolvedDepartureTime?.utcInstant != null,
                  isTimeUnconfirmed: hasAiResult && res?.resolvedDepartureTime?.needsUserConfirmation == true,
                  isDataUnavailable: hasAiResult && res?.resolvedDepartureTime?.utcInstant == null,
                ),
                enabled: !isLoading,
                validator: _timeValidator,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            LabeledField(
              'Arrival, airport local time',
              child: TextFormField(
                controller: arrTimeCtrl,
                decoration: _buildDeco(
                  semantic,
                  hint: 'e.g. 2026-08-20 14:30',
                  isPendingConfirm: hasAiResult && res?.resolvedArrivalTime?.utcInstant != null,
                  isTimeUnconfirmed: hasAiResult && res?.resolvedArrivalTime?.needsUserConfirmation == true,
                  isDataUnavailable: hasAiResult && res?.resolvedArrivalTime?.utcInstant == null,
                ),
                enabled: !isLoading,
                validator: _timeValidator,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            LabeledField(
              'Confirmation code',
              child: TextFormField(
                controller: confCodeCtrl,
                decoration: _buildDeco(
                  semantic,
                  isPendingConfirm: hasAiResult && res?.confirmationCode?.value != null,
                ),
                enabled: !isLoading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
