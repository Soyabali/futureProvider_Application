import 'package:dio/dio.dart';

import 'model.dart';

class Repo {
  final Dio _dio = Dio();

  Future<List<Model>> fetchTodos() async {
    // Using DummyJSON because it responds correctly to Dart/Flutter HTTP calls.
    const url = 'https://dummyjson.com/todos?limit=20';
    final response = await _dio.get<Map<String, dynamic>>(
      url,
      options: Options(
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load data. Status code: ${response.statusCode}');
    }

    final Map<String, dynamic> json = response.data ?? <String, dynamic>{};
    final List<dynamic> data = json['todos'] as List<dynamic>;
    return data.map((item) => Model.fromJson(item as Map<String, dynamic>)).toList();
  }
}