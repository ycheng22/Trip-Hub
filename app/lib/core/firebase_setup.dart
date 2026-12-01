import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

const _apiKey = String.fromEnvironment('FIREBASE_API_KEY');
const _appId = String.fromEnvironment('FIREBASE_APP_ID');
const _senderId = String.fromEnvironment('FIREBASE_SENDER_ID');
const _projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
const _authDomain = String.fromEnvironment('FIREBASE_AUTH_DOMAIN');
const _recaptchaSiteKey = String.fromEnvironment('RECAPTCHA_SITE_KEY');

/// Web config comes from --dart-define; Android uses google-services.json (null here).
FirebaseOptions? firebaseWebOptions() => kIsWeb
    ? const FirebaseOptions(
        apiKey: _apiKey,
        appId: _appId,
        messagingSenderId: _senderId,
        projectId: _projectId,
        authDomain: _authDomain,
      )
    : null;

const _appCheckEnabled = kIsWeb && _recaptchaSiteKey != '';

Future<void> setupFirebase() async {
  await Firebase.initializeApp(options: firebaseWebOptions());
  if (!_appCheckEnabled) return;
  try {
    await FirebaseAppCheck.instance.activate(providerWeb: ReCaptchaV3Provider(_recaptchaSiteKey));
  } catch (e) {
    debugPrint('App Check not activated: $e'); // the backend only monitors, so the app still works
  }
}

/// The App Check token to send, or null when App Check is off or unavailable.
Future<String?> appCheckToken() async {
  if (!_appCheckEnabled) return null;
  try {
    return await FirebaseAppCheck.instance.getToken().timeout(const Duration(seconds: 3));
  } catch (_) {
    return null;
  }
}
