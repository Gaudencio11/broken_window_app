import 'dart:io';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/utils/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

class FileService{

  final Dio _dio = DioClient.createDio('image');

  Future<Response> upload(XFile file, UserSession userSession) async {

    FormData formData = FormData.fromMap({
      "image": await MultipartFile.fromFile(
        file.path,
        filename: basename(file.path), // Extract file name from file path
      ),
      "user": userSession.userId
    });

    Response response;

    try{
      _dio.options.headers = {
        'Authorization': 'Bearer ${userSession.token}',
        "Content-Type": "multipart/form-data",
      };

      response = await _dio.post(
          "/upload",
          data: formData
      );

    } on SocketException {
      throw Exception("Wifi ou dados Móveis desligados");
    } catch (e) {
      print(e);
      throw Exception("Não foi possível se conectar aos Servidores");
    }

    return response;
  }

  Future<Response> delete(String imagePath, UserSession userSession) async {

    Response response;

    try{
      _dio.options.headers = {
        'Authorization': 'Bearer ${userSession.token}',
      };

      response = await _dio.post(
        "/delete",
        queryParameters: {
          'imagePath' : imagePath
        }
      );
    } on SocketException {
      throw Exception("Wifi ou dados Móveis desligados");
    } catch (e) {
      print(e);
      throw Exception("Não foi possível se conectar aos Servidores");
    }

    return response;
  }

  Future<Response> download(String imagePath, UserSession userSession) async {

    try{
      _dio.options.headers = {
        'Authorization': 'Bearer ${userSession.token}',
      };

      Response response = await _dio.get(
        "/download/$imagePath",
        options: Options(
          responseType: ResponseType.bytes,
        ),
      );

      return response;

    } on SocketException {
      throw Exception("Wifi ou dados Móveis desligados");
    } catch (e) {
      print(e);
      throw Exception("Não foi possível se conectar aos Servidores");
    }
  }


}