import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../models/dog.dart';

final service = GetIt.instance;

class DogService {
  Future<List<Dog>> fetchDogs(String name) async {
    try {
      final response = await service<Dio>().get(
        '/dogs',
        queryParameters: {'name': name.toLowerCase()},
      );

      final List<dynamic> data = response.data;
      
      return data.map((json) => Dog.fromJson(json)).toList();
      
    } on DioException catch (e) {
      print('Ошибка API: ${e.message}');
      throw Exception('Ошибка при загрузке данных: ${e.message}');
    } catch (e) {
      print('Неожиданная ошибка: $e');
      throw Exception('Произошла неизвестная ошибка');
    }
  }
}