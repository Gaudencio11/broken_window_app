import 'package:app_report_city_problems/constants.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/utils/dio_client.dart';
import 'package:dio/dio.dart';

class UserService{

  final Dio _dio = DioClient.createDio('user');

  Future<Response> getUser(UserSession userSession) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'GET',
      endpoint: "",
      userSession: userSession,
    );
  }

  Future<Response> update(User user, UserSession userSession) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/update',
      userSession: userSession,
      data: user.toMap(),
    );
  }

}