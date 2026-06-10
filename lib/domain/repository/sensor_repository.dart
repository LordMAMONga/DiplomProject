import '../../data/model/sensor_model.dart';

abstract class SensorRepository {
  Future<List<SensorModel>> getSensorData();
}
