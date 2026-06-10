import '../../domain/repository/sensor_repository.dart';
import '../datasource/api_service.dart';
import '../model/sensor_model.dart';

class RealSensorRepository implements SensorRepository {
  final ApiService apiService;

  RealSensorRepository(this.apiService);

  @override
  Future<List<SensorModel>> getSensorData() async {
    return await apiService.fetchSensors();
  }
}
