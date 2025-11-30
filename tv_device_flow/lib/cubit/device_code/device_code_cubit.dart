import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/device_code_response.dart';
import '../../data/providers/dio/api_service.dart';
import 'device_code_state.dart';

class DeviceCodeCubit extends Cubit<DeviceCodeState> {
  final ApiService apiService;

  DeviceCodeCubit({required this.apiService}) : super(DeviceCodeInitial());

  requestDeviceCode() async {

    try {
      emit(DeviceCodeLoading());
      final resp = await apiService.get(endPoint: '/device/code');

      // Parse the response into DeviceCodeResponse
     final deviceCodeResponse = DeviceCodeResponse.fromJson(resp.data);


      emit(DeviceCodeLoaded(response: deviceCodeResponse));
    } catch (error) {
      emit(DeviceCodeError(errorResponse: error.toString()));
    }
  }
}
