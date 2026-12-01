// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'demo_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the signed-in user is an anonymous demo visitor.

@ProviderFor(isDemo)
final isDemoProvider = IsDemoProvider._();

/// Whether the signed-in user is an anonymous demo visitor.

final class IsDemoProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the signed-in user is an anonymous demo visitor.
  IsDemoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isDemoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isDemoHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isDemo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isDemoHash() => r'4bfab33a782f74c96c1c788a499ab3c179743886';

/// Makes sure a demo visitor's sample trip exists (again, if it expired). Null for real users.

@ProviderFor(demoSeed)
final demoSeedProvider = DemoSeedProvider._();

/// Makes sure a demo visitor's sample trip exists (again, if it expired). Null for real users.

final class DemoSeedProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, FutureOr<String?>>
    with $FutureModifier<String?>, $FutureProvider<String?> {
  /// Makes sure a demo visitor's sample trip exists (again, if it expired). Null for real users.
  DemoSeedProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'demoSeedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$demoSeedHash();

  @$internal
  @override
  $FutureProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String?> create(Ref ref) {
    return demoSeed(ref);
  }
}

String _$demoSeedHash() => r'300e28737a36df2df1a7e8262cff7776ae5e52e7';

/// Set when "Try demo" is tapped: the trip list then opens the sample trip once.

@ProviderFor(DemoAutoOpen)
final demoAutoOpenProvider = DemoAutoOpenProvider._();

/// Set when "Try demo" is tapped: the trip list then opens the sample trip once.
final class DemoAutoOpenProvider extends $NotifierProvider<DemoAutoOpen, bool> {
  /// Set when "Try demo" is tapped: the trip list then opens the sample trip once.
  DemoAutoOpenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'demoAutoOpenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$demoAutoOpenHash();

  @$internal
  @override
  DemoAutoOpen create() => DemoAutoOpen();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$demoAutoOpenHash() => r'7db0405bc4e6a652325105e47b21da33df3ce53e';

/// Set when "Try demo" is tapped: the trip list then opens the sample trip once.

abstract class _$DemoAutoOpen extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
