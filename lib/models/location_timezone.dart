import 'package:json_annotation/json_annotation.dart';

part 'location_timezone.g.dart';

@JsonSerializable()
class LocationTimezone {
  final String offset;
  final String description;

  LocationTimezone({required this.offset, required this.description});

  factory LocationTimezone.fromJson(Map<String, dynamic> json) => _$LocationTimezoneFromJson(json);
  Map<String, dynamic> toJson() => _$LocationTimezoneToJson(this);
}
