import 'package:json_annotation/json_annotation.dart';

part 'weather_model.g.dart';

@JsonSerializable()
class WeatherResponse {
  final OutdoorWeather outdoor;
  final SpaceWeather spaceWeather;

  WeatherResponse({required this.outdoor, required this.spaceWeather});

  factory WeatherResponse.fromJson(Map<String, dynamic> json) =>
      _$WeatherResponseFromJson(json);
}

@JsonSerializable()
class OutdoorWeather {
  final String city;
  final String temp;
  final String humidity;
  final String pressure;
  final String wind;
  final String condition;
  final List<WeatherCardData> pastCards;
  final List<WeatherCardData> forecastCards;
  final List<WeatherCardData> hourlyCards;

  OutdoorWeather({
    required this.temp,
    required this.pastCards,
    required this.forecastCards,
    required this.city,
    required this.condition,
    required this.humidity,
    required this.pressure,
    required this.wind,
    required this.hourlyCards
  });

  factory OutdoorWeather.fromJson(Map<String, dynamic> json) =>
      _$OutdoorWeatherFromJson(json);
}

@JsonSerializable()
class WeatherCardData {
  final String title;
  final String temp;
  final String day;
  final String month;
  final String time;
  final String condition;
  final String humidity;
  final String pressure;
  final String wind;

  WeatherCardData({
    required this.title,
    required this.temp,
    required this.day,
    required this.month,
    required this.time,
    required this.condition,
    required this.wind,
    required this.pressure,
    required this.humidity,
  });

  factory WeatherCardData.fromJson(Map<String, dynamic> json) =>
      _$WeatherCardDataFromJson(json);
}

@JsonSerializable()
class SpaceWeather {
  final double kpIndex;
  final String statusText;
  final bool stormNow;

  SpaceWeather({
    required this.kpIndex,
    required this.statusText,
    required this.stormNow,
  });

  factory SpaceWeather.fromJson(Map<String, dynamic> json) =>
      _$SpaceWeatherFromJson(json);
}

class WeatherData {
  final String city;
  final String temp;
  final String humidity;
  final String pressure;
  final String wind;
  final String condition;
  final List<WeatherCardData> forecastCards;
  final List<DailyForecast> daily;
  final List<HourlyForecast> hourly;
  final SpaceWeather? spaceWeather;

  WeatherData({
    required this.city,
    required this.temp,
    required this.humidity,
    required this.pressure,
    required this.wind,
    required this.condition,
    required this.forecastCards,
    required this.daily,
    required this.hourly,
    this.spaceWeather,
  });
}

class WeatherCardDataThe {
  final String title;
  final String temp;
  final String dateStr;

  WeatherCardDataThe({
    required this.title,
    required this.temp,
    required this.dateStr,
  });
}

class HourlyForecast {
  final String time;
  final String temp;
  final bool isSelected;

  HourlyForecast({
    required this.time,
    required this.temp,
    this.isSelected = false,
  });
}

class DailyForecast {
  final String day;
  final String maxTemp;
  final String minTemp;

  DailyForecast({
    required this.day,
    required this.maxTemp,
    required this.minTemp,
  });
}
