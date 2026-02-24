import 'package:app_report_city_problems/constants.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/enums/vote_type.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/utils/dio_client.dart';
import 'package:dio/dio.dart';

class VoteService{

  final Dio _dio = DioClient.createDio('vote');

  Future<Response> vote(int postId, VoteType voteType, UserSession userSession) async {
    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/$postId/${voteType.value}',
      userSession: userSession,
    );
  }

  Future<Response> getVotes(int postId, UserSession userSession) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'GET',
      endpoint: '/$postId',
      userSession: userSession,
    );
  }

  Future<Response> removeVote(int postId, VoteType voteType, UserSession userSession) async {

    return DioClient.sendRequest(
      dio: _dio,
      method: 'POST',
      endpoint: '/remove-vote/$postId',
      userSession: userSession,
    );
  }
}