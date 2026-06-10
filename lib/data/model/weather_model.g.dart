// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherResponse _$WeatherResponseFromJson(Map<String, dynamic> json) =>
    WeatherResponse(
      outdoor: OutdoorWeather.fromJson(json['outdoor'] as Map<String, dynamic>),
      spaceWeather: SpaceWeather.fromJson(
        json['spaceWeather'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$WeatherResponseToJson(WeatherResponse instance) =>
    <String, dynamic>{
      'outdoor': instance.outdoor,
      'spaceWeather': instance.spaceWeather,
    };

OutdoorWeather _$OutdoorWeatherFromJson(Map<String, dynamic> json) =>
    OutdoorWeather(
      temp: json['temp'] as String,
      pastCards: (json['pastCards'] as List<dynamic>)
          .map((e) => WeatherCardData.fromJson(e as Map<String, dynamic>))
          .toList(),
      forecastCards: (json['forecastCards'] as List<dynamic>)
          .map((e) => WeatherCardData.fromJson(e as Map<String, dynamic>))
          .toList(),
      city: json['city'] as String,
      condition: json['condition'] as String,
      humidity: json['humidity'] as String,
      pressure: json['pressure'] as String,
      wind: json['wind'] as String,
      hourlyCards: (json['hourlyCards'] as List<dynamic>)
          .map((e) => WeatherCardData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OutdoorWeatherToJson(OutdoorWeather instance) =>
    <String, dynamic>{
      'city': instance.city,
      'temp': instance.temp,
      'humidity': instance.humidity,
      'pressure': instance.pressure,
      'wind': instance.wind,
      'condition': instance.condition,
      'pastCards': instance.pastCards,
      'forecastCards': instance.forecastCards,
      'hourlyCards': instance.hourlyCards,
    };

WeatherCardData _$WeatherCardDataFromJson(Map<String, dynamic> json) =>
    WeatherCardData(
      title: json['title'] as String,
      temp: json['temp'] as String,
      day: json['day'] as String,
      month: json['month'] as String,
      time: json['time'] as String,
      condition: json['condition'] as String,
      wind: json['wind'] as String,
      pressure: json['pressure'] as String,
      humidity: json['humidity'] as String,
    );

Map<String, dynamic> _$WeatherCardDataToJson(WeatherCardData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'temp': instance.temp,
      'day': instance.day,
      'month': instance.month,
      'time': instance.time,
      'condition': instance.condition,
      'humidity': instance.humidity,
      'pressure': instance.pressure,
      'wind': instance.wind,
    };

SpaceWeather _$SpaceWeatherFromJson(Map<String, dynamic> json) => SpaceWeather(
  kpIndex: (json['kpIndex'] as num).toDouble(),
  statusText: json['statusText'] as String,
  stormNow: json['stormNow'] as bool,
);

Map<String, dynamic> _$SpaceWeatherToJson(SpaceWeather instance) =>
    <String, dynamic>{
      'kpIndex': instance.kpIndex,
      'statusText': instance.statusText,
      'stormNow': instance.stormNow,
    };
