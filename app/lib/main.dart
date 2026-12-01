import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'app.dart';
import 'core/firebase_setup.dart';
import 'core/settings/app_settings.dart';
import 'features/trips/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Pushed pages show in the browser address bar, so a refresh stays on them.
  GoRouter.optionURLReflectsImperativeAPIs = true;
  await setupFirebase();
  final prefs = await SharedPreferences.getInstance();
  // Time zone data is needed synchronously by reminder rules; the notification permission prompt must
  // not block the first frame, so it runs in the background.
  tzdata.initializeTimeZones();
  unawaited(NotificationService().init());
  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const TripHubApp(),
    ),
  );
}
