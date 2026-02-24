import 'dart:io';

import 'package:app_report_city_problems/Database/user_token_database.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/enums/vote_type.dart';
import 'package:app_report_city_problems/model/map_filter.dart';
import 'package:app_report_city_problems/model/map_pin.dart';
import 'package:app_report_city_problems/model/post.dart';
import 'package:app_report_city_problems/model/post_votes.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/service/file_service.dart';
import 'package:app_report_city_problems/service/form_service.dart';
import 'package:app_report_city_problems/service/post_service.dart';
import 'package:app_report_city_problems/service/vote_service.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class PostController{

  final FormService formService = FormService();
  final UserTokenDatabase _userTokenDatabase = UserTokenDatabase();
  final PostService _postService = PostService();
  final FileService _fileService = FileService();
  final VoteService _voteService = VoteService();

  Future<bool> createPost(Post post) async{

    final userSession = await _getUserSession();
    try{
      await _postService.create(post, userSession);
    }catch(e){
      await _fileService.delete(post.imagePath!, userSession);
      rethrow;
    }
    return true;
  }

  Future<String> uploadImage(XFile? pickedImage) async{

    final userSession = await _getUserSession();

    if(pickedImage == null){
      throw InternalServerException("Escolha uma Imagem");
    }

    Response response = await _fileService.upload(pickedImage, userSession);
    String imagePath = response.data as String;
    return imagePath;
  }

  Future<File> downloadImage(String imagePath) async{
    final userSession = await _getUserSession();

    final tempDir = await getTemporaryDirectory();
    final uniqueName = imagePath.split('.').first;
    final filePath = '${tempDir.path}/$uniqueName';

    Response response = await _fileService.download(imagePath, userSession);
    File file = File(filePath);
    await file.writeAsBytes(response.data);

    return file;
  }

  Future<String> updatePost(Post post) async{
    final userSession = await _getUserSession();
    Response response = await _postService.update(post, userSession);

    return response.data.toString();
  }

  Future<List> getMapPins(MapFilter mapFilter) async{
    final userSession = await _getUserSession();
    Response response = await _postService.mapPins(mapFilter, userSession);

    List<dynamic> mapPinList = (response.data != null)
        ? response.data.map((item) => MapPin.fromMap(item)).toList()
        :[];

    return mapPinList;
  }

  Future<Post> getPost(int postId) async{
    final userSession = await _getUserSession();
    Response response = await _postService.detail(postId, userSession);

    return Post.fromMap(response.data);
  }

  Future<List> getUsersPost() async {
    final userSession = await _getUserSession();
    Response response = await _postService.userPosts(MapFilter(), userSession);

    List<dynamic> usersPost = (response.data != null)
        ? response.data.map((item) => Post.fromMap(item)).toList()
        :[];

    return usersPost;
  }

  Future<String> resolvePost(int postId) async{
    final userSession = await _getUserSession();
    Response response = await _postService.resolvePost(postId, userSession);
    return response.data;
  }

  Future<String> deletePost(int postId) async{
    final userSession = await _getUserSession();
    Response response = await _postService.deletePost(postId, userSession);
    return response.data;
  }

  Future<PostVotes> vote(int postId, VoteType voteType) async {
    final userSession = await _getUserSession();

    Response response = await _voteService.vote(postId, voteType, userSession);
    return PostVotes.fromMap(response.data);

  }

  Future<PostVotes> getVotes(int postId) async {
    final userSession = await _getUserSession();
    Response response =  await _voteService.getVotes(postId, userSession);
    return PostVotes.fromMap(response.data);
  }

  Future<UserSession> _getUserSession() async {
    final userSession = await _userTokenDatabase.getSession();
    if (userSession == null) {
      throw UnauthorizedException();
    }
    return userSession;
  }
}