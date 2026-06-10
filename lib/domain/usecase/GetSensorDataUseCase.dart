import '../../data/model/sensor_model.dart';
import '../repository/sensor_repository.dart';

class GetSensorDataUseCase {
  final SensorRepository repository;

  GetSensorDataUseCase(this.repository);

  Future<List<SensorModel>> call() async {
    return await repository.getSensorData();
  }
}