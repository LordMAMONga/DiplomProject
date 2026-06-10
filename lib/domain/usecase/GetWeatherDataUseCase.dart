import 'package:weather/data/model/weather_model.dart';
import 'package:weather/domain/repository/weather_repository.dart';

class GetWeatherDataUseCase {
  final WeatherRepository repository;

  GetWeatherDataUseCase(this.repository);

  Future<WeatherResponse> call() async {
    return await repository.getWeatherData();
  }
}
