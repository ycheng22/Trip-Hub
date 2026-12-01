import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'feature_flags_provider.g.dart';

class FeatureFlagsConfig {
  final bool enableWeatherCard;
  final bool enableFaaStatus;
  final bool enableStaticMap;

  const FeatureFlagsConfig({
    this.enableWeatherCard = true,
    this.enableFaaStatus = true,
    this.enableStaticMap = true,
  });
}

@riverpod
class FeatureFlags extends _$FeatureFlags {
  @override
  FeatureFlagsConfig build() => const FeatureFlagsConfig();

  void toggleWeather(bool val) => state = FeatureFlagsConfig(enableWeatherCard: val, enableFaaStatus: state.enableFaaStatus, enableStaticMap: state.enableStaticMap);
  void toggleFaa(bool val) => state = FeatureFlagsConfig(enableWeatherCard: state.enableWeatherCard, enableFaaStatus: val, enableStaticMap: state.enableStaticMap);
  void toggleMap(bool val) => state = FeatureFlagsConfig(enableWeatherCard: state.enableWeatherCard, enableFaaStatus: state.enableFaaStatus, enableStaticMap: val);
}
