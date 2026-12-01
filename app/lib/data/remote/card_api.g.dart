// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cardApi)
final cardApiProvider = CardApiProvider._();

final class CardApiProvider
    extends $FunctionalProvider<CardApi, CardApi, CardApi>
    with $Provider<CardApi> {
  CardApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cardApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cardApiHash();

  @$internal
  @override
  $ProviderElement<CardApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CardApi create(Ref ref) {
    return cardApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CardApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CardApi>(value),
    );
  }
}

String _$cardApiHash() => r'9b19900671c9e69450d42d90204771588c759d80';
