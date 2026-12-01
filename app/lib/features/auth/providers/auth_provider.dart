import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../demo/demo_provider.dart';

part 'auth_provider.g.dart';

/// A sentence a person can act on, never a raw exception.
String authErrorMessage(Object error) {
  if (error is FirebaseAuthException) {
    return switch (error.code) {
      'network-request-failed' => 'No connection. Check your internet and try again.',
      'too-many-requests' => 'Too many attempts. Please wait a moment.',
      'popup-closed-by-user' || 'cancelled-popup-request' => 'Sign-in was cancelled.',
      'popup-blocked' => 'Your browser blocked the sign-in window. Allow pop-ups and try again.',
      _ => 'Could not sign in. Please try again.',
    };
  }
  return 'Could not sign in. Please try again.';
}

@Riverpod(keepAlive: true)
Stream<User?> authState(Ref ref) {
  return FirebaseAuth.instance.authStateChanges();
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {}

  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    try {
      if (kIsWeb) {
        await FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider());
        state = const AsyncValue.data(null);
        return;
      }
      final googleSignIn = GoogleSignIn();
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        state = const AsyncValue.data(null);
        return; // User canceled
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// A private anonymous account; the backend fills it with a sample trip.
  Future<void> signInAsDemo() async {
    state = const AsyncValue.loading();
    try {
      ref.read(demoAutoOpenProvider.notifier).set(true);
      await FirebaseAuth.instance.signInAnonymously();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Drops the current sandbox and opens a fresh one.
  Future<void> restartDemo() async {
    await signOut();
    if (!state.hasError) await signInAsDemo();
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    try {
      if (!kIsWeb) await GoogleSignIn().signOut();
      await FirebaseAuth.instance.signOut();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
