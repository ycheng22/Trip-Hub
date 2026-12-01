// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tripCards)
final tripCardsProvider = TripCardsFamily._();

final class TripCardsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TripCard>>,
          List<TripCard>,
          Stream<List<TripCard>>
        >
    with $FutureModifier<List<TripCard>>, $StreamProvider<List<TripCard>> {
  TripCardsProvider._({
    required TripCardsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'tripCardsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tripCardsHash();

  @override
  String toString() {
    return r'tripCardsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<TripCard>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<TripCard>> create(Ref ref) {
    final argument = this.argument as String;
    return tripCards(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TripCardsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tripCardsHash() => r'9853acb91c05ae3f38c58a45ed4d993f0195b0f8';

final class TripCardsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<TripCard>>, String> {
  TripCardsFamily._()
    : super(
        retry: null,
        name: r'tripCardsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TripCardsProvider call(String tripId) =>
      TripCardsProvider._(argument: tripId, from: this);

  @override
  String toString() => r'tripCardsProvider';
}
