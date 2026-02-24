import 'package:app_report_city_problems/view/utils.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class User {

  int? id;
  int? profileId; // check ncessidade
  String? cpf;
  String? email;
  String? password;
  String? fullName;
  String? nickname;
  String? birthDate;
  int? cityId;
  int? neighborhoodId;
  String? cityName;
  String? neighborhoodName;
  int? roleId;
  String? inviteCode;
  int? numberOfPosts;
  String? creationDate;
  //bool active;

  User({
    this.id,
    this.profileId,
    this.cpf,
    this.email,
    this.password,
    this.fullName,
    this.nickname,
    this.birthDate,
    this.cityId,
    this.neighborhoodId,
    this.inviteCode,
  });

  //receiving from API
  User.fromMap(Map<String, dynamic> map)
    : id = map["id"],
      profileId = map["profileId"], // check if this is needed
      cpf = map["cpf"],
      email = map["email"],
      fullName = map["fullName"],
      nickname = map["nickname"],
      birthDate = map["birthDate"],
      cityId = map["cityId"],
      neighborhoodId = map["neighborhoodId"],
      cityName = map["cityName"],
      neighborhoodName = map["neighborhoodName"],
      roleId = map["roleId"],
      numberOfPosts = map["numberOfPosts"],
      creationDate = map["creationDate"];

  //Sending to API
  Map<String, dynamic> toMap(){
    return{
      "cpf": cpf,
      "email": email,
      "password": password,
      "fullName": fullName,
      "nickname": nickname,
      "birthDate": birthDate,
      "cityId": cityId,
      "neighborhoodId": neighborhoodId,
      "inviteCode" : inviteCode,
      "creationDate" : creationDate,
    };
  }
}