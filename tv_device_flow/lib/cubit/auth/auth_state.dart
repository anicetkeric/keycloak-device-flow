import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class AuthState extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {
}

class AuthLoading extends AuthState {
}

class AuthError extends AuthState {
  final String errorResponse;

  AuthError({
    required this.errorResponse,
  });

  @override
  List<Object> get props => [errorResponse];
}

class AuthLoaded extends AuthState {
  final dynamic response;

  AuthLoaded({
    required this.response,
  });

  @override
  List<Object> get props => [response];
}
