import 'package:dio/dio.dart';
import 'package:lesson_05/data/models/affairs_model.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';

class AffairsApiService {
  final Dio _dio = Dio();

  Future<List<AffairsModel>> getAffairs() async {
    _dio.interceptors.add(TalkerDioLogger());
    final Response response = await _dio.get('https://dummyjson.com/todos');
    final List todos = response.data['todos'];       

    return todos.map((e) => AffairsModel.fromJson(e)).toList();
  }
}
