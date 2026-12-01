import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/remote/dto/external_dtos.dart';
import '../../../data/remote/external_data_api.dart';

part 'external_data_provider.g.dart';

/// [codesCsv] is a comma-separated, sorted list of IATA codes (stable family key).
@Riverpod(keepAlive: true)
Future<List<AirportDto>> airports(Ref ref, String codesCsv) {
  final codes = codesCsv.split(',').where((c) => c.isNotEmpty).toList();
  return ref.watch(externalDataApiProvider).airports(codes);
}

@riverpod
Future<WeatherDto> weather(Ref ref, String iata, DateTime atUtc) {
  return ref.watch(externalDataApiProvider).weather(iata, atUtc);
}

@riverpod
Future<FaaStatusDto> faaStatus(Ref ref, String iata) {
  return ref.watch(externalDataApiProvider).faa(iata);
}
