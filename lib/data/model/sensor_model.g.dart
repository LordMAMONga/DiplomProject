// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SensorModel _$SensorModelFromJson(Map<String, dynamic> json) => SensorModel(
  temp: (json['currentTemp'] as num).toDouble(),
  humidity: (json['currentHum'] as num).toInt(),
  time: json['tempStatus'] as String,
);

Map<String, dynamic> _$SensorModelToJson(SensorModel instance) =>
    <String, dynamic>{
      'currentTemp': instance.temp,
      'currentHum': instance.humidity,
      'tempStatus': instance.time,
    };
