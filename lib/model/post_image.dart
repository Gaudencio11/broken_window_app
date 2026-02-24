import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class PostImage{

  int postId;
  XFile? imageFile; // Stores the URL of image

  PostImage({
    required this.postId,
    required this.imageFile,
  });

  PostImage.fromMap(Map<String, dynamic> map)
      : postId = map["postId"],
        imageFile = map["imageFile"];

  Map<String, dynamic> toMap(){
    return{
      "postId": postId,
      "imageFile": MultipartFile.fromFile(imageFile!.path, filename: 'test.jpg'),
    };
  }
}