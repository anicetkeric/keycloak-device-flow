
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/token_response.dart';
import '../../data/providers/dio/api_service.dart';
import 'auth_state.dart';


class AuthCubit extends Cubit<AuthState> {

  final ApiService apiService;

  AuthCubit({required this.apiService}) : super(AuthInitial());

  startTokenPolling(String deviceCode) async {
    emit(AuthLoading());

    while (true) {
      try {
        final resp = await apiService.get(endPoint: "/device/token", params: {"deviceCode": deviceCode});

        final tokenResponse = TokenResponse.fromJson(resp.data);

        // Success! The user has approved the device.
        if (tokenResponse.accessToken != null) {
          emit(AuthLoaded(response: resp));
          break;
        }

      } catch (error) {
        emit(AuthError(errorResponse: error.toString()));
      }

      await Future.delayed(Duration(seconds: 5));
    }
  }

}
