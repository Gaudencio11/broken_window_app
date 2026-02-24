import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapPinMark {
  static Marker createPinMark({
      required LatLng position,
      required int postId,
      required Function(LatLng) centerMap,
      required Function(LatLng) openPostCard
  }){
    return Marker(
      alignment: const Alignment(0, -0.18),
      width: 80.0,
      height: 80.0,
      point: position,
      child: CupertinoButton(
        onPressed: () {
          centerMap(position);
          openPostCard(position);
        },
        child: const Icon(Icons.location_on, color: Colors.deepPurpleAccent, size: 40),
      ),
    );
  }
}
