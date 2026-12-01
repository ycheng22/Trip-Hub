// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CardController)
final cardControllerProvider = CardControllerProvider._();

final class CardControllerProvider
    extends $AsyncNotifierProvider<CardController, void> {
  CardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cardControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cardControllerHash();

  @$internal
  @override
  CardController create() => CardController();
}

String _$cardControllerHash() => r'65d0fb4d55dcf133620e264ce9d4b13900cb7383';

abstract class _$CardController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
