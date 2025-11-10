import 'package:json_annotation/json_annotation.dart';
import 'package:rest_api_using_factry/models/location_coordinates.dart';
import 'package:rest_api_using_factry/models/location_timezone.dart';

part 'location.g.dart';

@JsonSerializable()
class Location {
  final LocationCoordinates coordinates;
  @JsonKey(name: "timezone")
  final LocationTimezone timeZone;

  Location({required this.coordinates, required this.timeZone});

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);
  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
