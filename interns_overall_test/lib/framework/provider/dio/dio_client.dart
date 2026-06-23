import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:interns_overall_test/framework/utils/session.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';

class DioClient {
  final Dio dio;

  DioClient({required this.dio});

  Map<String, dynamic> getHeaders({bool isTokenRequiredInHeader = true}) {
    final headers = {
      AppConstants.contentType: AppConstants.headerContentType,
      AppConstants.accept: AppConstants.headerAccept,
    };

    if (isTokenRequiredInHeader) {
      headers.addAll({AppConstants.xAuthToken: Session.getUserToken});
    }

    return headers;
  }

  Future<dynamic> postResult(
      String endPoint,
      Map<String, dynamic>? requestBody, {
        bool isTokenRequiredInHeader = true,
      }) async {
    try {
      dio.options.headers = getHeaders(isTokenRequiredInHeader: isTokenRequiredInHeader);
      debugPrint('return from dio client try');
      return dio.post(endPoint, data: requestBody);
    } catch (e) {
      debugPrint('return from dio client catch');
      rethrow;
    }
  }

  Future<dynamic> getResult(String endPoint, {bool isTokenRequiredInHeader = true}) async {
    try {
      dio.options.headers = getHeaders(isTokenRequiredInHeader: isTokenRequiredInHeader);
      return await dio.get(endPoint);
    } catch (e) {
      rethrow;
    }
  }
}