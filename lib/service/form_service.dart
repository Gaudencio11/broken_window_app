import 'package:app_report_city_problems/utils/dio_client.dart';
import 'package:dio/dio.dart';

class FormService{

  final Dio _dio = DioClient.createDio('form');

  Future<Response> neighborhoodList(int? cityId) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'GET',
      endpoint: '/neighborhood/$cityId',
    );
  }

  Future<Response> cityList() async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'GET',
      endpoint: '/city',
    );
  }

  Future<Response> problemTypeList() async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'GET',
      endpoint: '/problem-list',
    );
  }
}