import 'package:dio/dio.dart';
import 'package:weather/data/model/weather_model.dart';

import '../model/sensor_model.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<SensorModel>> fetchSensors() async {
    try {
      final response = await dio.get(
        '                                                                                                                                                                                               ',
      );
      List<dynamic> data = response.data;
      return data
          .map<SensorModel>(
            (e) => SensorModel.fromJson(e as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      throw Exception('Ошибка при загрузке данных: $e');
    }
  }

  Future<WeatherResponse> fetchWeather() async {
    try {
      final response = await dio.get(
        'https://georgianne-unrejoiced-takingly.ngrok-free.dev/api/dashboard/current',
      );
      return WeatherResponse.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Ошибка при загрузке: $e');
    }
  }
}
