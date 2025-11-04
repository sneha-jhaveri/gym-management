import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/api_constants.dart';
import '../../core/network/network_info.dart';

// Service locator
final sl = GetIt.instance;

/// Initialize all dependencies
Future<void> initializeDependencies() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  sl.registerLazySingleton<Connectivity>(() => Connectivity());

  sl.registerLazySingleton<Dio>(() {
    final dio = Dio();
    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.options.connectTimeout = ApiConstants.connectTimeout;
    dio.options.receiveTimeout = ApiConstants.receiveTimeout;
    dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    return dio;
  });

  // Core
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl()),
  );

  // Features - Members
  // Data sources
  // sl.registerLazySingleton<MemberRemoteDataSource>(
  //   () => MemberRemoteDataSourceImpl(sl()),
  // );

  // Repositories
  // sl.registerLazySingleton<MemberRepository>(
  //   () => MemberRepositoryImpl(
  //     remoteDataSource: sl(),
  //     networkInfo: sl(),
  //   ),
  // );

  // Use cases
  // sl.registerLazySingleton(() => GetMembersUseCase(sl()));

  // BLoC
  // sl.registerFactory(
  //   () => MemberBloc(
  //     getMembersUseCase: sl(),
  //   ),
  // );

  // Add more features here...
}
