import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../data/model/device_code_response.dart';

@immutable
abstract class DeviceCodeState extends Equatable {
  @override
  List<Object> get props => [];
}

class DeviceCodeInitial extends DeviceCodeState {
}

class DeviceCodeLoading extends DeviceCodeState {
}

class DeviceCodeError extends DeviceCodeState {
  final String errorResponse;

  DeviceCodeError({
    required this.errorResponse,
  });

  @override
  List<Object> get props => [errorResponse];
}

class DeviceCodeLoaded extends DeviceCodeState {
  final DeviceCodeResponse response;

  DeviceCodeLoaded({
    required this.response,
  });

  @override
  List<Object> get props => [response];
}
