import 'package:app_report_city_problems/model/confirm_email.dart';
import 'package:app_report_city_problems/model/login_credentials.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/utils/dio_client.dart';
import 'package:dio/dio.dart';


class AuthenticationService{

  final Dio _dio = DioClient.createDio('auth');

  Future<Response> login(LoginCredentials loginCredentials) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/login',
      data: loginCredentials.toMap(),
    );
  }

  Future<Response> sendEmailConfirmation(String email) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/send-email-confirmation',
      data: {"email": email},
    );
  }

  Future<Response> confirmEmail(ConfirmEmail confirmEmail) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/confirm-email',
      data: confirmEmail.toMap(),
    );
  }

  Future<Response> register(User user) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/register',
      data: user.toMap(),
    );
  }

  logout(UserSession userSession) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/logout',
      userSession: userSession
    );
  }
}