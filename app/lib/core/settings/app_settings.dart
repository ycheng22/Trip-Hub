import 'dart:ui' show PlatformDispatcher;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Device-local app settings (not synced to the account; see showcase design notes).
enum TemperatureUnit { fahrenheit, celsius }

class AppSettings {
  final TemperatureUnit temperatureUnit;

  const AppSettings({required this.temperatureUnit});

  AppSettings copyWith({TemperatureUnit? temperatureUnit}) =>
      AppSettings(temperatureUnit: temperatureUnit ?? this.temperatureUnit);
}

/// Overridden in main() with the instance loaded before runApp.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider must be overridden in main()'),
);

class AppSettingsNotifier extends Notifier<AppSettings> {
  static const _tempUnitKey = 'settings.temperatureUnit';

  @override
  AppSettings build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final stored = prefs.getString(_tempUnitKey);
    final unit = TemperatureUnit.values.where((u) => u.name == stored).firstOrNull ?? _defaultUnit();
    return AppSettings(temperatureUnit: unit);
  }

  /// °F for US (and its territories that use it), °C everywhere else.
  static TemperatureUnit _defaultUnit() {
    const fahrenheitRegions = {'US', 'PR', 'GU', 'VI', 'AS', 'MP', 'LR', 'BS', 'BZ', 'KY', 'PW'};
    final region = PlatformDispatcher.instance.locale.countryCode?.toUpperCase();
    return fahrenheitRegions.contains(region) ? TemperatureUnit.fahrenheit : TemperatureUnit.celsius;
  }

  Future<void> setTemperatureUnit(TemperatureUnit unit) async {
    state = state.copyWith(temperatureUnit: unit);
    await ref.read(sharedPreferencesProvider).setString(_tempUnitKey, unit.name);
  }
}

final appSettingsProvider = NotifierProvider<AppSettingsNotifier, AppSettings>(AppSettingsNotifier.new);

/// "64°F" or "18°C" from a Fahrenheit value.
String formatTemperature(double fahrenheit, TemperatureUnit unit) {
  return switch (unit) {
    TemperatureUnit.fahrenheit => '${fahrenheit.round()}°F',
    TemperatureUnit.celsius => '${((fahrenheit - 32) * 5 / 9).round()}°C',
  };
}
