class AirportDto {
  final String iata;
  final String name;
  final String city;
  final String country;
  final double lat;
  final double lng;
  final String ianaTimeZone;

  const AirportDto({
    required this.iata,
    required this.name,
    required this.city,
    required this.country,
    required this.lat,
    required this.lng,
    required this.ianaTimeZone,
  });

  factory AirportDto.fromJson(Map<String, dynamic> j) => AirportDto(
        iata: j['iata'] as String,
        name: j['name'] as String? ?? '',
        city: j['city'] as String? ?? '',
        country: j['country'] as String? ?? '',
        lat: (j['lat'] as num).toDouble(),
        lng: (j['lng'] as num).toDouble(),
        ianaTimeZone: j['ianaTimeZone'] as String? ?? 'UTC',
      );
}

class WeatherDto {
  final double tempF;
  final int? weatherCode;
  final String condition;
  final int? precipProbability;
  final double? windMph;

  const WeatherDto({
    required this.tempF,
    required this.weatherCode,
    required this.condition,
    required this.precipProbability,
    required this.windMph,
  });

  factory WeatherDto.fromJson(Map<String, dynamic> j) => WeatherDto(
        tempF: (j['tempF'] as num).toDouble(),
        weatherCode: (j['weatherCode'] as num?)?.toInt(),
        condition: j['condition'] as String? ?? 'Unknown',
        precipProbability: (j['precipProbability'] as num?)?.toInt(),
        windMph: (j['windMph'] as num?)?.toDouble(),
      );
}

class FaaEventDto {
  final String type;
  final String? reason;
  final String? avgDelay;
  final String? maxDelay;
  final String? trend;
  final String? endTime;

  const FaaEventDto({
    required this.type,
    this.reason,
    this.avgDelay,
    this.maxDelay,
    this.trend,
    this.endTime,
  });

  factory FaaEventDto.fromJson(Map<String, dynamic> j) => FaaEventDto(
        type: j['type'] as String,
        reason: j['reason'] as String?,
        avgDelay: j['avgDelay'] as String?,
        maxDelay: j['maxDelay'] as String?,
        trend: j['trend'] as String?,
        endTime: j['endTime'] as String?,
      );
}

class FaaStatusDto {
  /// One of: normal, events, unavailable.
  final String state;
  final String? reason;
  final DateTime? updatedAt;
  final List<FaaEventDto> events;

  const FaaStatusDto({
    required this.state,
    this.reason,
    this.updatedAt,
    this.events = const [],
  });

  factory FaaStatusDto.fromJson(Map<String, dynamic> j) => FaaStatusDto(
        state: j['state'] as String? ?? 'unavailable',
        reason: j['reason'] as String?,
        updatedAt: j['updatedAt'] == null ? null : DateTime.tryParse(j['updatedAt'] as String),
        events: ((j['events'] as List?) ?? const [])
            .map((e) => FaaEventDto.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
