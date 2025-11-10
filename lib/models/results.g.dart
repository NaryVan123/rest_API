// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'results.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Results _$ResultsFromJson(Map<String, dynamic> json) => Results(
  name: Name.fromJson(json['name'] as Map<String, dynamic>),
  gender: json['gender'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  cell: json['cell'] as String,
  nat: json['nat'] as String,
  dob: Dob.fromJson(json['dob'] as Map<String, dynamic>),
  location: Location.fromJson(json['location'] as Map<String, dynamic>),
  picture: Picture.fromJson(json['picture'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ResultsToJson(Results instance) => <String, dynamic>{
  'gender': instance.gender,
  'email': instance.email,
  'phone': instance.phone,
  'cell': instance.cell,
  'nat': instance.nat,
  'dob': instance.dob,
  'name': instance.name,
  'location': instance.location,
  'picture': instance.picture,
};
