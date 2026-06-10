import 'package:workmanager/workmanager.dart';

import 'core/services/notification_service.dart';
import 'data/datasource/api_service.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      await NotificationService.init();

      final apiService = ApiService();
      final response = await apiService.fetchWeather();
      final spaceWeather = response.spaceWeather;

      if (spaceWeather.stormNow == true) {
        await NotificationService.showStormWarning(
          '⚠️ Магнитная буря!',
          'Статус: ${spaceWeather.statusText}. Индекс: ${spaceWeather.kpIndex}',
        );
      }

      return Future.value(true);
    } catch (e) {
      return Future.value(false);
    }
  });
}
