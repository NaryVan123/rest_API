import 'package:json_annotation/json_annotation.dart';
import 'package:rest_api_using_factry/models/dob.dart';
import 'package:rest_api_using_factry/models/location.dart';
import 'package:rest_api_using_factry/models/name.dart';
import 'package:rest_api_using_factry/models/picture.dart';

part 'results.g.dart';

@JsonSerializable()
class Results {
  final String gender;
  final String email;
  final String phone;
  final String cell;
  final String nat;
  final Dob dob;
  final Name name;
  final Location location;
  final Picture picture;

  Results({
    required this.name,
    required this.gender,
    required this.email,
    required this.phone,
    required this.cell,
    required this.nat,
    required this.dob,
    required this.location,
    required this.picture,
  });

  factory Results.fromJson(Map<String, dynamic> json) => _$ResultsFromJson(json);

  Map<String, dynamic> toJson() => _$ResultsToJson(this);
}
