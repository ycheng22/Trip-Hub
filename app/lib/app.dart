import 'core/theme/theme_provider.dart';
import 'core/widgets/app_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'features/auth/presentation/login_page.dart';
import 'features/trips/presentation/trip_list_page.dart';
import 'features/trips/presentation/trip_form_page.dart';
import 'features/trips/presentation/trip_detail_page.dart';
import 'features/trips/presentation/trip_route_page.dart';
import 'features/auth/providers/auth_provider.dart';
import 'domain/entities/trip.dart';
import 'features/settings/presentation/settings_page.dart';

// A simple listenable to trigger router refresh
class AuthNotifier extends ChangeNotifier {
  AuthNotifier(this.ref) {
    ref.listen(authStateProvider, (_, __) => notifyListeners());
  }
  final Ref ref;
}

final routerProvider = Provider<GoRouter>((ref) {
  final authNotifier = AuthNotifier(ref);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: authNotifier,
    redirect: (context, state) {
      final authState = ref.read(authStateProvider);
      final isLoading = authState.isLoading;
      final user = authState.value;
      final isLoggingIn = state.matchedLocation == '/login';

      if (isLoading) return null;

      if (user == null && !isLoggingIn) {
        final target = state.uri.toString();
        return target == '/' ? '/login' : Uri(path: '/login', queryParameters: {'from': target}).toString();
      }
      if (user != null && isLoggingIn) {
        return state.uri.queryParameters['from'] ?? '/';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const TripListPage(),
        routes: [
          GoRoute(
            path: 'settings',
            builder: (context, state) => const SettingsPage(),
          ),
          GoRoute(
            path: 'trips/new',
            builder: (context, state) => const TripFormPage(),
          ),
          GoRoute(
            path: 'trips/:id',
            builder: (context, state) {
              final trip = state.extra as Trip?;
              if (trip != null) return TripDetailPage(trip: trip);
              return TripRoutePage(
                tripId: state.pathParameters['id']!,
                builder: (t) => TripDetailPage(trip: t),
              );
            },
          ),
          // Card forms: a real route so the browser's Back button returns to the trip.
          GoRoute(
            path: 'trips/:id/form',
            builder: (context, state) {
              final form = state.extra;
              if (form is Widget) return form;
              return TripRoutePage(
                tripId: state.pathParameters['id']!,
                builder: (t) => TripDetailPage(trip: t),
              );
            },
          ),
          GoRoute(
            path: 'trips/:id/edit',
            builder: (context, state) {
              final trip = state.extra as Trip?;
              if (trip != null) return TripFormPage(existingTrip: trip);
              return TripRoutePage(
                tripId: state.pathParameters['id']!,
                builder: (t) => TripFormPage(existingTrip: t),
              );
            },
          ),
        ],
      ),
    ],
  );
});



class TripHubApp extends ConsumerWidget {
  const TripHubApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final theme = ref.watch(appThemeProvider);

    return MaterialApp.router(
      title: 'TripHub',
      theme: theme,
      routerConfig: router,
      // Login fills the window; every other page is a centered column on wide screens.
      builder: (context, child) => ListenableBuilder(
        listenable: router.routerDelegate,
        builder: (context, child) => AppFrame(
          fullBleed: router.routerDelegate.currentConfiguration.uri.path == '/login',
          child: child!,
        ),
        child: child,
      ),
    );
  }
}
