import '../../../data/model/sensor_model.dart';

class SensorState {
  final bool isLoading;
  final SensorModel? sensorData;
  final String? errorMessage;

  const SensorState({
    this.isLoading = false,
    this.sensorData,
    this.errorMessage,
  });
  SensorState copyWith({
    bool? isLoading,
    SensorModel? sensorData,
    String? errorMessage,
  }) {
    return SensorState(
      isLoading: isLoading ?? this.isLoading,
      sensorData: sensorData ?? this.sensorData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}