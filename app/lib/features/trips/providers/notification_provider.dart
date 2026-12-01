import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/notification_service.dart';

part 'notification_provider.g.dart';

@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) {
  final service = NotificationService();
  // Ensure init is called, though it's async, we might want to initialize it early in app startup.
  return service;
}

/// Current reminder permission state; invalidate after the user changes permissions.
@riverpod
Future<NotificationStatus> notificationStatus(Ref ref) {
  return ref.watch(notificationServiceProvider).status();
}
