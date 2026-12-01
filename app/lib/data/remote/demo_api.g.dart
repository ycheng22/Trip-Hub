// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'demo_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(demoApi)
final demoApiProvider = DemoApiProvider._();

final class DemoApiProvider
    extends $FunctionalProvider<DemoApi, DemoApi, DemoApi>
    with $Provider<DemoApi> {
  DemoApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'demoApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$demoApiHash();

  @$internal
  @override
  $ProviderElement<DemoApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DemoApi create(Ref ref) {
    return demoApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DemoApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DemoApi>(value),
    );
  }
}

String _$demoApiHash() => r'3f1b3040d469589260735c9f1514aa242abce135';
