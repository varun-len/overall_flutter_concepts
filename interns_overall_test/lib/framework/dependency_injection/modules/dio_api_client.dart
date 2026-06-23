import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:interns_overall_test/framework/provider/dio/dio_client.dart';
import 'package:interns_overall_test/framework/provider/dio/network_interceptors.dart';

@module
abstract class DioApiClient {

  @lazySingleton
  DioClient getDevelopmentDioClient(){
    final Dio dio = Dio(BaseOptions(
      baseUrl: "",
      sendTimeout: const Duration(milliseconds: 500000),
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(milliseconds: 500000),
    ));

    dio.interceptors.add(networkInterceptor(dio));
    return DioClient(dio: dio);
  }
}