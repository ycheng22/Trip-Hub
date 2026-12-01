import 'package:freezed_annotation/freezed_annotation.dart';

part 'time_triplet.freezed.dart';
part 'time_triplet.g.dart';

@freezed
abstract class TimeTriplet with _$TimeTriplet {
  const factory TimeTriplet({
    required DateTime utcInstant,
    required String ianaTimeZone,
    required String rawLocalText,
    @Default(false) bool confirmedByUser,
  }) = _TimeTriplet;

  factory TimeTriplet.fromJson(Map<String, dynamic> json) =>
      _$TimeTripletFromJson(json);
}
