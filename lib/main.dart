import 'dart:io';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/domain/usecase/GetWeatherDataUseCase.dart';
import 'package:weather/ui/cubit/sensor/sensor_cubit.dart';
import 'package:weather/ui/cubit/weather/weather_cubit.dart';
import 'package:weather/ui/main/main_screen.dart';
import 'package:workmanager/workmanager.dart';

import 'background_task.dart';
import 'core/services/notification_service.dart';
import 'data/datasource/api_service.dart';
import 'data/repository/real_sensor_repository.dart';
import 'data/repository/real_weather_repository.dart';
import 'domain/usecase/GetSensorDataUseCase.dart';
import 'package:permission_handler/permission_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Permission.notification.isDenied.then((value) {
    if (value) {
      Permission.notification.request();
    }
  });

  await NotificationService.init();

  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    Workmanager().initialize(callbackDispatcher, isInDebugMode: true);

    Workmanager().registerPeriodicTask(
      "1",
      "checkSpaceWeatherTask",
      frequency: const Duration(minutes: 15),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
      constraints: Constraints(networkType: NetworkType.connected),
    );
  }

  final apiService = ApiService();
  final sensorRepository = RealSensorRepository(apiService);
  final getSensorDataUseCase = GetSensorDataUseCase(sensorRepository);

  final weatherRepository = RealWeatherRepository(apiService);
  final getWeatherDataUseCase = GetWeatherDataUseCase(weatherRepository);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<SensorCubit>(
          create: (context) => SensorCubit(getSensorDataUseCase)..loadSensors(),
        ),
        BlocProvider<WeatherCubit>(
          create: (context) =>
              WeatherCubit(getWeatherDataUseCase: getWeatherDataUseCase)
                ..loadWeather(),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainScreen(),
      ),
    ),
  );
}
