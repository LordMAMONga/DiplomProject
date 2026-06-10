import 'package:weather/data/datasource/api_service.dart';
import 'package:weather/data/model/weather_model.dart';
import 'package:weather/domain/repository/weather_repository.dart';

class RealWeatherRepository implements WeatherRepository {
  final ApiService apiService;

  RealWeatherRepository(this.apiService);

  @override
  Future<WeatherResponse> getWeatherData() async {
    return await apiService.fetchWeather();
  }
}
