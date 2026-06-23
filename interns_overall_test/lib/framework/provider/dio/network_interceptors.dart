import 'package:dio/dio.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';

InterceptorsWrapper networkInterceptor(Dio dio){
  return InterceptorsWrapper(
      onRequest: (request, handler){
        AppConstants.showLog('REQUEST => ${request.method} ${request.uri}');
        handler.next(request);
      },

      onResponse: (response, handler){
        AppConstants.showLog('RESPONSE => ${response.statusCode} ${response.realUri.path}  ${response.data}');
        handler.next(response);
      },

      onError: (error, handler){
        AppConstants.showLog('ERROR[${error.response?.statusCode}] => ${error.requestOptions.uri}');
        handler.next(error);
      }
  );
}