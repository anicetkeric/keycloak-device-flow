import 'package:get_it/get_it.dart';
import 'dart:developer' as developer;

import '../cubit/auth/auth_cubit.dart';
import '../cubit/device_code/device_code_cubit.dart';
import '../data/providers/dio/api_service.dart';
import '../data/providers/dio/dio_factory.dart';


GetIt locator = GetIt.instance;

void setupLocator() async {
  Stopwatch stopwatch = Stopwatch()..start();

  locator.registerLazySingleton<DioFactory>(() => DioFactory());

  final dio = await locator<DioFactory>().getDio();

  locator.registerLazySingleton(() => ApiService(dio));

  locator.registerSingleton(DeviceCodeCubit(apiService: locator<ApiService>()));
  locator.registerSingleton(AuthCubit(apiService: locator<ApiService>()));

  developer.log('Locator setup took ${stopwatch.elapsedMilliseconds} ms');
  stopwatch.stop();
}
