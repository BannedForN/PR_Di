import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'interceptors/api_interceptor.dart';
import 'widgets/dog_list.dart';

void setupService() {
  GetIt.instance.registerLazySingleton<Dio>(() => Dio(
        BaseOptions(
          baseUrl: 'https://api.api-ninjas.com/v1',
          connectTimeout: const Duration(seconds: 10),
        ),
      )..interceptors.addAll([
          ApiInterceptor(),
          PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseBody: true,
            compact: true,
          ),
        ]));
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupService();
  runApp(const DogApp());
}

class DogApp extends StatelessWidget {
  const DogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Справочник собак',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Породы собак', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.brown,
        ),
        body: const DogList(), 
      ),
    );
  }
}