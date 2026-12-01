import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'notification_calculator.dart';
import '../../../domain/entities/card.dart';

/// What the app may do with reminders right now.
enum NotificationStatus {
  /// Notifications and exact alarms are allowed.
  ready,

  /// Notifications are allowed but exact alarms are not: reminders still fire, a few minutes late at worst.
  exactAlarmMissing,

  /// Notifications are blocked: nothing is scheduled.
  notificationsDenied,

  /// This platform (web) has no reminders.
  unsupported,
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  NotificationStatus _status = kIsWeb ? NotificationStatus.unsupported : NotificationStatus.ready;

  Future<void> init() async {
    if (_initialized || kIsWeb) return;

    tz.initializeTimeZones();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings initializationSettingsIOS = DarwinInitializationSettings();
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _plugin.initialize(settings: initializationSettings);
    _initialized = true;
    // Cards used to be scheduled before the server assigned their id, so every new card shared the
    // id derived from ''. Drop anything left behind under it.
    for (var i = 0; i < 5; i++) {
      await _plugin.cancel(id: _generateId('', i));
    }
    await requestPermissions();
  }

  /// Asks for the notification permission (Android 13+/iOS) and refreshes [status].
  /// Exact alarms are never prompted for: without them reminders use inexact scheduling.
  Future<void> requestPermissions() async {
    if (kIsWeb) return;
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      await android?.requestNotificationsPermission();
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      final granted = await ios?.requestPermissions(alert: true, badge: true, sound: true);
      _status = (granted ?? false) ? NotificationStatus.ready : NotificationStatus.notificationsDenied;
      return;
    }
    await _refreshStatus();
  }

  Future<void> _refreshStatus() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    final enabled = await android.areNotificationsEnabled() ?? false;
    final exact = await android.canScheduleExactNotifications() ?? false;
    _status = !enabled
        ? NotificationStatus.notificationsDenied
        : (exact ? NotificationStatus.ready : NotificationStatus.exactAlarmMissing);
  }

  Future<NotificationStatus> status() async {
    await init();
    await _refreshStatus();
    return _status;
  }

  bool get hasPermission => _status != NotificationStatus.notificationsDenied;

  /// Helper to get an integer ID from a string ID (e.g. card ID).
  int _generateId(String cardId, int offset) {
    return cardId.hashCode + offset;
  }

  Future<void> cancelNotificationsForCard(String cardId) async {
    if (kIsWeb) return;
    await init();
    // We cancel a range of IDs associated with the card.
    // Each card might have multiple notifications (e.g. flight has checkin + bag drop)
    for (int i = 0; i < 5; i++) {
      await _plugin.cancel(id: _generateId(cardId, i));
    }
  }

  Future<void> _schedule(int id, String title, String body, DateTime triggerTime) async {
    await init();
    await _refreshStatus();
    if (_status == NotificationStatus.notificationsDenied) return;

    final triggerTz = tz.TZDateTime.from(triggerTime, tz.local);
    // Do not schedule if it's already in the past
    if (triggerTz.isBefore(tz.TZDateTime.now(tz.local))) return;

    final platformChannelSpecifics = const NotificationDetails(
      android: AndroidNotificationDetails(
        'trip_reminders',
        'Trip Reminders',
        channelDescription: 'Reminders for flights, hotels, and rentals',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );

    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: triggerTz,
      notificationDetails: platformChannelSpecifics,
      androidScheduleMode: _status == NotificationStatus.ready
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  Future<void> scheduleForCard(TripCard card) async {
    if (kIsWeb) return;
    await init();
    // Always cancel existing before scheduling
    await cancelNotificationsForCard(card.id);

    if (card is FlightCard) {
      final checkInTime = NotificationCalculator.calculateFlightCheckIn(card);
      if (checkInTime != null) {
        await _schedule(
          _generateId(card.id, 0),
          'Flight Check-in',
          'Check-in opens for flight ${card.airline ?? ''} ${card.flightNumber ?? ''}',
          checkInTime,
        );
      }

      final bagDropTime = NotificationCalculator.calculateBaggageDrop(card);
      if (bagDropTime != null) {
        await _schedule(
          _generateId(card.id, 1),
          'Baggage Drop Deadline',
          'Latest time to arrive for baggage drop for flight ${card.airline ?? ''} ${card.flightNumber ?? ''}',
          bagDropTime,
        );
      }

      // 6. Return parking pin/unpin isn't a notification, but if we need a reminder:
      // We handle UI pin via provider, but maybe a local notification is also nice?
      // Wait, prompt only explicitly required UI pin for parking.
      // We'll skip local notification for return parking unless needed.
    } else if (card is CarRentalCard) {
      final pickupTime = NotificationCalculator.calculateCarPickup(card);
      if (pickupTime != null) {
        await _schedule(
          _generateId(card.id, 0),
          'Car Rental Pickup',
          'Pick up your car at ${card.company ?? ''} in 2 hours',
          pickupTime,
        );
      }

      final returnTime = NotificationCalculator.calculateCarDropoff(card);
      if (returnTime != null) {
        await _schedule(
          _generateId(card.id, 1),
          'Car Rental Return',
          'Return your car at ${card.company ?? ''} in 3 hours. Remember to refuel!',
          returnTime,
        );
      }
    } else if (card is HotelCard) {
      final checkoutTime = NotificationCalculator.calculateHotelCheckout(card);
      if (checkoutTime != null) {
        await _schedule(
          _generateId(card.id, 0),
          'Hotel Checkout',
          'Check out time at ${card.hotelName ?? ''} is approaching.',
          checkoutTime,
        );
      }
    }
  }
}
