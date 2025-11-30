import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tv_device_flow/core/router/route_constants.dart';
import 'package:tv_device_flow/views/home_screen.dart';
import 'package:tv_device_flow/views/setup_screen.dart';
import 'package:tv_device_flow/views/splash_screen.dart';
import '../../cubit/device_code/device_code_cubit.dart';
import '../locator_service.dart';
import 'route_exception.dart';

class AppRouter {
  const AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {

    switch (settings.name) {
      case RouteConstants.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
      case RouteConstants.setup:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => locator.get<DeviceCodeCubit>(),
            child: const SetupScreen(),
          ),
        );
      case RouteConstants.home:
        return MaterialPageRoute(
            builder: (_) => const HomeScreen());
      default:
        throw const RouteException('Route not found!');
    }
  }
}
