import 'package:flutter_bloc/flutter_bloc.dart';
import 'sensor_state.dart';
import '../../../domain/usecase/GetSensorDataUseCase.dart';

class SensorCubit extends Cubit<SensorState> {
  final GetSensorDataUseCase _getSensorDataUseCase;

  SensorCubit(this._getSensorDataUseCase) : super(const SensorState());

  Future<void> loadSensors() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final data = await _getSensorDataUseCase.call();

      emit(
        state.copyWith(
          isLoading: false,
          sensorData: data.isNotEmpty ? data.last : null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Ошибка получения данных: ${e.toString()}',
        ),
      );
    }
  }
}
