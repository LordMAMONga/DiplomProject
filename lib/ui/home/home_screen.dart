import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workmanager/workmanager.dart';
import 'package:weather/ui/home/weather_item.dart';

import '../../data/model/weather_model.dart';
import '../cubit/weather/weather_cubit.dart';
import '../cubit/weather/weather_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Сразу загружаем данные при входе
    context.read<WeatherCubit>().loadWeather();

    // Запускаем таймер обновления
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      context.read<WeatherCubit>().loadWeather();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Основной фон
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF5A81EB), Color(0xFF31265A)],
              ),
            ),
          ),

          // Декоративные круги
          Positioned(
            top: 50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFE94D74).withOpacity(0.3),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFE94D74).withOpacity(0.3),
                    blurRadius: 100,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 300,
            right: -80,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF4DB6AC).withOpacity(0.2),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4DB6AC).withOpacity(0.3),
                    blurRadius: 100,
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight:
                  MediaQuery.of(context).size.height -
                      MediaQuery.of(context).padding.top,
                ),
                child: BlocBuilder<WeatherCubit, WeatherState>(
                  builder: (context, state) {
                    if (state.isLoading && state.weatherData == null) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    if (state.weatherData != null) {
                      final data = state.weatherData!;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Кнопки управления
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 10.0,
                              right: 24.0,
                              left: 24.0,
                              bottom: 0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.refresh,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      // 1. Обновляем интерфейс
                                      context
                                          .read<WeatherCubit>()
                                          .loadWeather();

                                      // 2. 🔥 Пиннаем фоновую задачу для проверки уведомлений
                                      Workmanager().registerOneOffTask(
                                        "test_notification_${DateTime.now().millisecondsSinceEpoch}",
                                        "weatherUpdateTask",
                                      );

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Запрос отправлен! Сверните приложение.",
                                          ),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.tune,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          WeatherCardsCarousel(cards: data.forecastCards),

                          // Стеклянная панель со статистикой
                          Transform.translate(
                            offset: const Offset(0, -40),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 10,
                                    sigmaY: 10,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 24,
                                      horizontal: 30,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.2),
                                        width: 1,
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        _buildStatRow(
                                          Icons.water_drop,
                                          'Влажность',
                                          data.humidity,
                                          const Color(0xFF4DB6AC),
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 12.0,
                                          ),
                                          child: Divider(
                                            color: Colors.white24,
                                            height: 1,
                                          ),
                                        ),
                                        _buildStatRow(
                                          Icons.thermostat,
                                          'Давление',
                                          data.pressure,
                                          const Color(0xFFE94D74),
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 12.0,
                                          ),
                                          child: Divider(
                                            color: Colors.white24,
                                            height: 1,
                                          ),
                                        ),
                                        _buildStatRow(
                                          Icons.air,
                                          'Ветер',
                                          data.wind,
                                          const Color(0xFFA5B4DF),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          if (data.spaceWeather != null)
                            _buildSpaceWeatherCard(data.spaceWeather!),

                          const SizedBox(height: 150),
                        ],
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
      IconData icon,
      String label,
      String value,
      Color iconColor,
      ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 16),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildSpaceWeatherCard(SpaceWeather spaceData) {
    final isStorm = spaceData.stormNow;
    final accentColor = isStorm ? const Color(0xFFE94D74) : const Color(0xFF4DB6AC);
    final bgColor = isStorm
        ? const Color(0xFFE94D74).withOpacity(0.15)
        : Colors.white.withOpacity(0.1);
    final borderColor = isStorm
        ? const Color(0xFFE94D74).withOpacity(0.3)
        : Colors.white.withOpacity(0.2);

    return Transform.translate(
      offset: const Offset(0, -20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: borderColor, width: 1),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        isStorm ? Icons.warning_amber_rounded : Icons.satellite_alt,
                        color: accentColor,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Космическая погода',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Kp-Индекс',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            spaceData.kpIndex.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Состояние',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              spaceData.statusText,
                              style: TextStyle(
                                color: accentColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.right,
                              softWrap: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}