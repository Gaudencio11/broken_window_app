import 'package:latlong2/latlong.dart';

class MapPin {

  int postId;
  String latitude;
  String longitude;
  LatLng position;

  MapPin({
    required this.postId,
    required this.latitude,
    required this.longitude,
    required this.position,
  });

  MapPin.fromMap(Map<String, dynamic> map)
    : postId = map["postId"],
      latitude = map["latitude"],
      longitude = map["longitude"],
      position = LatLng(double.parse(map["latitude"]), double.parse(map["longitude"]));

  Map<String, dynamic> toMap() {
    return {
      "postId": postId,
      "latitude": latitude,
      "longitude": longitude,
      "position": position,
    };
  }
}