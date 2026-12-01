class Env {
  // Production Cloud Run URL
  static const String prodApiBaseUrl = 'https://triphub-backend-ivmhdctgja-ue.a.run.app';

  // Support local override via --dart-define=API_URL=http://...
  static const String _overrideUrl = String.fromEnvironment('API_URL');

  static String get apiBaseUrl {
    if (_overrideUrl.isNotEmpty) {
      return _overrideUrl;
    }
    // Default to the live Cloud Run backend so physical devices, emulators, and release builds work seamlessly
    return prodApiBaseUrl;
  }
}
