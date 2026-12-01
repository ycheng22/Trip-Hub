// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'minute_ticker_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Emits the current UTC time now and every 30 seconds (drives live countdowns).

@ProviderFor(minuteTicker)
final minuteTickerProvider = MinuteTickerProvider._();

/// Emits the current UTC time now and every 30 seconds (drives live countdowns).

final class MinuteTickerProvider
    extends
        $FunctionalProvider<AsyncValue<DateTime>, DateTime, Stream<DateTime>>
    with $FutureModifier<DateTime>, $StreamProvider<DateTime> {
  /// Emits the current UTC time now and every 30 seconds (drives live countdowns).
  MinuteTickerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'minuteTickerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$minuteTickerHash();

  @$internal
  @override
  $StreamProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<DateTime> create(Ref ref) {
    return minuteTicker(ref);
  }
}

String _$minuteTickerHash() => r'50c0c9f969e73a0426942078b9aa259ad7cfbd5a';
