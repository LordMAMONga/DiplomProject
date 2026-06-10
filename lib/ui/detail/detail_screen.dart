import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/weather_model.dart';
import '../cubit/weather/weather_cubit.dart';
import '../cubit/weather/weather_state.dart';

class WeatherDetailScreen extends StatelessWidget {
  final WeatherCardData selectedCard;

  const WeatherDetailScreen({super.key, required this.selectedCard});

  String _getWeatherIcon(String condition, String time) {
    final hour = int.tryParse(time.split(':').first) ?? 12;
    final isNight = hour >= 20 || hour <= 6;

    switch (condition.toLowerCase()) {
      case 'ясно':
        return isNight
            ? 'assets/images/clear_night.png'
            : 'assets/images/clear.png';
      case 'облачно':
        return isNight
            ? 'assets/images/cloudy_night.png'
            : 'assets/images/cloudy.png';
      case 'дождь':
        return isNight
            ? 'assets/images/rain_night.png'
            : 'assets/images/rain.png';
      case 'ливень':
        return isNight
            ? 'assets/images/moon_cloud_mid_rain.png'
            : 'assets/images/cloudy_and_rainy.png';
      default:
        return 'assets/images/moon_cloud_fast_wind.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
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

          SafeArea(
            child: BlocBuilder<WeatherCubit, WeatherState>(
              builder: (context, state) {
                if (state.weatherData != null) {
                  final data = state.weatherData!;
                  final displayTemp = selectedCard.temp;

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.arrow_back_ios_new,
                                color: Colors.white,
                                size: 20,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                            const Text(
                              'Прогноз',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        data.city,
                                        style: const TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.w900,
                                          color: Colors.white,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        '$displayTemp°',
                                        style: const TextStyle(
                                          fontSize: 86,
                                          fontWeight: FontWeight.w900,
                                          color: Colors.white,
                                          height: 1,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        '${selectedCard.day} ${selectedCard.month}',
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.white.withOpacity(0.8),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Image.asset(
                                    _getWeatherIcon(
                                      selectedCard.condition,
                                      selectedCard.time,
                                    ),
                                    width: 140,
                                    height: 140,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 30),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildGlassStatPill(
                                    Icons.water_drop,
                                    selectedCard.humidity,
                                    const Color(0xFF4DB6AC),
                                  ),
                                  _buildGlassStatPill(
                                    Icons.thermostat,
                                    selectedCard.pressure,
                                    const Color(0xFFE94D74),
                                  ),
                                  _buildGlassStatPill(
                                    Icons.air,
                                    selectedCard.wind,
                                    const Color(0xFFA5B4DF),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 40),
                              Text(
                                selectedCard.title,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 20),

                              SizedBox(
                                height: 150,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: data.hourly.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(width: 16),
                                  itemBuilder: (context, index) {
                                    final item = data.hourly[index];
                                    return _buildGlassHourlyCard(
                                      item.time,
                                      item.temp,
                                      _getWeatherIcon(
                                        selectedCard.condition,
                                        item.time,
                                      ),
                                      item.isSelected,
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(height: 40),
                              const Text(
                                'На неделю',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 16),

                              _buildDailyGlassPanel(data.forecastCards),

                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyGlassPanel(List<WeatherCardData> forecastData) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: forecastData.map((item) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
                Image.asset(
                  _getWeatherIcon(item.condition, "12:00"),
                  width: 35,
                  height: 35,
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    '${item.temp}°',
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGlassStatPill(IconData icon, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassHourlyCard(
    String time,
    String temp,
    String imagePath,
    bool isSelected,
  ) {
    return Container(
      width: 90,
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.white.withOpacity(0.2)
            : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isSelected
              ? Colors.white.withOpacity(0.4)
              : Colors.white.withOpacity(0.1),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          Image.asset(imagePath, width: 45, height: 45),
          const SizedBox(height: 12),
          Text(
            temp,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
