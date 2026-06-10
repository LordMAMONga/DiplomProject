import '../../data/model/weather_model.dart';

abstract class WeatherRepository {
  Future<WeatherResponse> getWeatherData();
}
