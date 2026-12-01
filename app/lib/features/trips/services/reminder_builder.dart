import '../../../domain/entities/card.dart';
import 'notification_calculator.dart';
import 'notification_service.dart';
import 'trip_zones.dart';

enum ReminderState { scheduled, passed, timeUnconfirmed, permissionMissing }

class ReminderItem {
  const ReminderItem({
    required this.cardId,
    required this.title,
    required this.subject,
    required this.triggerUtc,
    required this.zone,
    required this.state,
    required this.isDeadline,
  });

  final String cardId;
  final String title; // "Check-in opens"
  final String subject; // "Frontier 3134", "Hertz", "Marriot NYC"
  final DateTime triggerUtc;
  final String zone; // IANA zone to show the trigger time in
  final ReminderState state;
  final bool isDeadline;
}

String _subjectOf(TripCard card) {
  String clean(String? s) => s?.trim() ?? '';
  if (card is FlightCard) return [clean(card.airline), clean(card.flightNumber)].where((s) => s.isNotEmpty).join(' ');
  if (card is CarRentalCard) return clean(card.company);
  if (card is HotelCard) return clean(card.hotelName);
  return '';
}

/// How long a reminder that already fired stays listed as 'Passed'.
const _passedVisibleFor = Duration(hours: 24);

/// Classifies every reminder the trip's cards would produce, soonest first.
/// not confirmed -> timeUnconfirmed; confirmed, future, notifications blocked -> permissionMissing;
/// confirmed and already past -> passed; otherwise scheduled.
List<ReminderItem> buildReminders(
  List<TripCard> cards,
  DateTime nowUtc,
  TripZones zones,
  NotificationStatus status,
) {
  final items = <ReminderItem>[];
  for (final card in cards) {
    if (card.isDeleted) continue;
    for (final spec in NotificationCalculator.specsFor(card)) {
      final isPast = spec.triggerUtc.isBefore(nowUtc);
      // Nothing left to remind: an unconfirmed reminder that is already due, or a long-gone one.
      if (isPast && (!spec.confirmed || nowUtc.difference(spec.triggerUtc) > _passedVisibleFor)) continue;
      final ReminderState state;
      if (!spec.confirmed) {
        state = ReminderState.timeUnconfirmed;
      } else if (isPast) {
        state = ReminderState.passed;
      } else if (status == NotificationStatus.notificationsDenied) {
        state = ReminderState.permissionMissing;
      } else {
        state = ReminderState.scheduled;
      }
      items.add(ReminderItem(
        cardId: card.id,
        title: spec.title,
        subject: _subjectOf(card),
        triggerUtc: spec.triggerUtc,
        zone: card is FlightCard ? zones.zoneForFlightTime(card, arrival: false) : zones.zoneForCard(card),
        state: state,
        isDeadline: spec.isDeadline,
      ));
    }
  }
  items.sort((a, b) => a.triggerUtc.compareTo(b.triggerUtc));
  return items;
}
