import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'minute_ticker_provider.g.dart';

/// Emits the current UTC time now and every 30 seconds (drives live countdowns).
@riverpod
Stream<DateTime> minuteTicker(Ref ref) async* {
  yield DateTime.now().toUtc();
  yield* Stream.periodic(const Duration(seconds: 30), (_) => DateTime.now().toUtc());
}
