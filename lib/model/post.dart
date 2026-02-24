import 'dart:io';

class Post {

  int id;
  int? userId;
  String? problemTitle;
  int problemTypeId;
  String? problemTypeName;
  String? nickname;
  File? imageFile;
  String? imagePath;
  String description;
  bool? resolved;
  int? upVotes;
  int? downVotes;
  String latitude;
  String longitude;
  String address;
  String date;
  //neighborhood Id
  //report quantity

  Post({
    required this.id,
    this.userId,
    this.problemTitle,
    required this.problemTypeId,
    this.problemTypeName,
    this.imageFile,
    this.imagePath, //check Required
    required this.description,
    this.resolved,
    this.upVotes,
    this.downVotes,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.date,
  });

  Post.fromMap(Map<String, dynamic> map)
    : id = map["id"],
      userId = map["userId"],
      problemTitle = map["problemTitle"],
      problemTypeId = map["problemTypeId"],
      problemTypeName = map["problemTypeName"],
      nickname = map["nickname"],
      imagePath = map["imagePath"],
      description = map["description"],
      resolved = map["resolved"],
      upVotes = map["upVotes"] ?? 0,
      downVotes = map["downVotes"] ?? 0,
      latitude = map["latitude"],
      longitude = map["longitude"],
      address = map["address"],
      date = map["date"]; // check if this is needed

  Map<String, dynamic> toMap(){
    return{
      "id": id,
      "userId": userId,
      "imagePath": imagePath,
      "problemTypeId": problemTypeId,
      "problemTypeName": problemTypeName,
      "description": description,
      "latitude": latitude,
      "longitude": longitude,
      "address": address,
      "date": date,
    };
  }

  bool isResolved(){
    if(resolved == null || resolved == false){
      return false;
    }
    return true;
  }
}