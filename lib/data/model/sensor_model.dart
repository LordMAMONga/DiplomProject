import 'package:json_annotation/json_annotation.dart';

part 'sensor_model.g.dart';

@JsonSerializable()
class SensorModel {
  @JsonKey(name: 'currentTemp')
  double temp;
  @JsonKey(name: 'currentHum')
  int humidity;
  @JsonKey(name: 'tempStatus')
  String time;

  SensorModel({required this.temp, required this.humidity, required this.time});

  factory SensorModel.fromJson(Map<String, dynamic> json) =>
      _$SensorModelFromJson(json);
}
