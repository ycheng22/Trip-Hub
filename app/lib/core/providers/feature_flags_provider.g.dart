// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_flags_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FeatureFlags)
final featureFlagsProvider = FeatureFlagsProvider._();

final class FeatureFlagsProvider
    extends $NotifierProvider<FeatureFlags, FeatureFlagsConfig> {
  FeatureFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featureFlagsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featureFlagsHash();

  @$internal
  @override
  FeatureFlags create() => FeatureFlags();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeatureFlagsConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeatureFlagsConfig>(value),
    );
  }
}

String _$featureFlagsHash() => r'31e7a49c668adf021ccd71448e2a82ae9ebe5bb3';

abstract class _$FeatureFlags extends $Notifier<FeatureFlagsConfig> {
  FeatureFlagsConfig build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FeatureFlagsConfig, FeatureFlagsConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FeatureFlagsConfig, FeatureFlagsConfig>,
              FeatureFlagsConfig,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
