import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/map_filter.dart';
import 'package:app_report_city_problems/model/post.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/utils/dio_client.dart';
import 'package:dio/dio.dart';

class PostService{

  final Dio _dio = DioClient.createDio('post');

  Future<Response> create(Post post, UserSession userSession) {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/create',
      userSession: userSession,
      data: post.toMap(),
    );
  }

  Future<Response> detail(int postId, UserSession userSession) {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'GET',
      endpoint: '/detail/$postId',
      userSession: userSession,
    );
  }

  Future<Response> mapPins(MapFilter mapFilter, UserSession userSession) {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/map-posts',
      userSession: userSession,
      data: mapFilter.toMap(),
    );
  }

  Future<Response> userPosts(MapFilter mapFilter, UserSession userSession) {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/user-posts',
      userSession: userSession,
      data: mapFilter.toMap(),
    );
  }

  Future<Response> resolvePost(int postId, UserSession userSession) {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/resolve/$postId',
      userSession: userSession,
    );
  }

  Future<Response> deletePost(int postId, UserSession userSession) {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/delete/$postId',
      userSession: userSession,
    );
  }

  Future<Response> update(Post post, UserSession userSession) {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/update',
      userSession: userSession,
      data: post.toMap(),
    );
  }

}