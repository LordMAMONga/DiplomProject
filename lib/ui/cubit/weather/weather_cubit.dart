import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/ui/cubit/weather/weather_state.dart';

import '../../../data/model/weather_model.dart';
import '../../../domain/usecase/GetWeatherDataUseCase.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherDataUseCase getWeatherDataUseCase;

  WeatherCubit({required this.getWeatherDataUseCase})
    : super(const WeatherState());

  Future<void> loadWeather() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final WeatherResponse response = await getWeatherDataUseCase.call();
      final out = response.outdoor;

      final List<WeatherCardData> fullCarousel = [
        ...out.pastCards,
        ...out.forecastCards,
      ];

      List<DailyForecast> dailyList = out.forecastCards.skip(1).map((item) {
        return DailyForecast(
          day: item.title,
          maxTemp: '${item.temp}°',
          minTemp: '${(int.tryParse(item.temp) ?? 0) - 4}°',
        );
      }).toList();

      final realData = WeatherData(
        city: out.city,
        temp: out.temp,
        humidity: out.humidity,
        pressure: out.pressure,
        wind: out.wind,
        condition: out.condition,
        forecastCards: fullCarousel,
        daily: dailyList,
        hourly: out.hourlyCards.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return HourlyForecast(
            time: item.time,
            temp: '${item.temp}°C',
            isSelected: index == 6,
          );
        }).toList(),
        spaceWeather: response.spaceWeather,
      );

      emit(state.copyWith(isLoading: false, weatherData: realData));
    } catch (e) {
      print('❌ Ошибка в Cubit: $e');
      emit(
        state.copyWith(isLoading: false, errorMessage: 'Ошибка загрузки: $e'),
      );
    }
  }
}
