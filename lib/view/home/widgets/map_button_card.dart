import 'package:app_report_city_problems/view/post/create_post.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapButtonCard {
  static Marker createButtonMark({required LatLng position, required BuildContext context, required Function() cleanMark}) {
    return Marker(
      width: 250.0,
      height: 125.0,
      point: position,
      alignment: Alignment.topCenter,
      child: Card(
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            color: Colors.deepPurpleAccent,
            width: 4.0,
          ),
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Relatar um problema nessa localização?",
                style: TextStyle(fontSize: 15),
                textAlign: TextAlign.center,
              ),
            ),
            const Spacer(),
            CupertinoButton(
              color: Colors.deepPurpleAccent,
              borderRadius: const BorderRadius.only(topRight: Radius.circular(20), topLeft: Radius.circular(20)),
              onPressed: () {
                cleanMark();
                Navigator.of(context, rootNavigator: true).push(
                  CupertinoPageRoute(builder: (context) => CreatePost.fromMap(position)),
                );
              },
              child: const Text("relatar"),
            ),
          ],
        ),
      ),
    );
  }
}

