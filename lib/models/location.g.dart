// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
  coordinates: LocationCoordinates.fromJson(
    json['coordinates'] as Map<String, dynamic>,
  ),
  timeZone: LocationTimezone.fromJson(json['timezone'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  'coordinates': instance.coordinates,
  'timezone': instance.timeZone,
};
