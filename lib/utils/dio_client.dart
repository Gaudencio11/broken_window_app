import 'package:app_report_city_problems/constants.dart';
import 'package:app_report_city_problems/exception/connection_exception.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:dio/dio.dart';

abstract class DioClient {
  static Dio createDio(String url) {
    return  Dio(BaseOptions(
      baseUrl: '${Constants.BASE_URL}/$url',
      connectTimeout: Constants.TIMEOUT_DURATION,
      validateStatus: (status) {
        return true;
      }
    ));
  }

  static Future<Response> sendRequest({
    required Dio dio,
    required String method,
    required String endpoint,
    UserSession? userSession,
    Map<String, dynamic>? data,
  }) async {
    Response response;
    try {
      if (userSession != null) {
        dio.options.headers = {'Authorization': 'Bearer ${userSession.token}'};
      }

      switch (method.toUpperCase()) {
        case 'GET':
          response = await dio.get(endpoint);
        case 'POST':
          response =  await dio.post(endpoint, data: data);
        default:
          throw Exception("Unsupported HTTP method: $method");
      }
    } catch (e) {
      throw ConnectionException();
    }
    if (response.statusCode == 401) {
      throw UnauthorizedException();
    }
    if (response.statusCode == 500) {
      throw InternalServerException();
    }
    //we deal with these errors in controller
    if(response.statusCode != 200 && response.statusCode != 202 && response.statusCode != 400){
      throw ConnectionException("Não foi possível completar ação");
    }
    return response;
  }
}