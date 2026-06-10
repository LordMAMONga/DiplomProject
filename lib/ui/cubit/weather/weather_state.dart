import '../../../data/model/weather_model.dart';

class WeatherState {
  final bool isLoading;
  final WeatherData? weatherData;
  final String? errorMessage;

  const WeatherState({
    this.isLoading = false,
    this.weatherData,
    this.errorMessage,
  });

  WeatherState copyWith({
    bool? isLoading,
    WeatherData? weatherData,
    String? errorMessage,
    bool clearError = false,
  }) {
    return WeatherState(
      isLoading: isLoading ?? this.isLoading,
      weatherData: weatherData ?? this.weatherData,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
