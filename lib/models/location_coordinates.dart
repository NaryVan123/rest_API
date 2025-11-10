import 'package:json_annotation/json_annotation.dart';
part 'location_coordinates.g.dart';

@JsonSerializable()
class LocationCoordinates {
  final String latitude;
  final String longitude;

  LocationCoordinates({required this.latitude, required this.longitude});

  factory LocationCoordinates.fromJson(Map<String, dynamic> json) => _$LocationCoordinatesFromJson(json);
  Map<String, dynamic> toJson() => _$LocationCoordinatesToJson(this);
}
