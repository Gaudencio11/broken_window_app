import 'dart:async';

import 'package:app_report_city_problems/constants.dart';
import 'package:app_report_city_problems/utils/location_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class ChooseLocationMap extends StatefulWidget {

  final LatLng? initialPosition;

  const ChooseLocationMap({super.key, this.initialPosition});

  @override
  State<ChooseLocationMap> createState() => _ChooseLocationMapState();

}

class _ChooseLocationMapState extends State<ChooseLocationMap> {

  MapController mapController = MapController();
  final _defaultLocation = const LatLng(-7.119523, -34.842475);
  final defaultZoom = 18.0;
  late LatLng initialLocation;

  Future<LatLng>? _futureInitialLocation;
  Marker? _userLocationMarker;
  StreamSubscription<Position>? _positionStreamSubscription;

  @override
  void initState() {
    super.initState();

    _futureInitialLocation = _startLocation();
    _updateUserPosition();
  }

  @override
  void dispose() {
    _positionStreamSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Map",
          style: TextStyle(fontSize: 20),
        ),
        backgroundColor: Colors.white,
        border: null,
      ),
      child: Material(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Alinhamento horizontal
          children: [
            Expanded(
              child: FutureBuilder<LatLng>(
                future: _futureInitialLocation,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                        child: Text(
                          'Bucando Sua Localização...',
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[400]
                          ),
                        )
                    );
                  } else {
                    LatLng initialLocation = _defaultLocation;

                    if (snapshot.hasData) {
                      initialLocation = snapshot.data!;
                    }

                    return Stack(
                        children: [
                          FlutterMap(
                            mapController: mapController,
                            options: MapOptions(
                              initialCenter: initialLocation,
                              initialZoom: defaultZoom,
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                "https://api.tomtom.com/map/1/tile/basic/main/{z}/{x}/{y}.png?key=${Constants
                                    .TOMTOM_API_KEY}",
                              ),
                              MarkerLayer(
                                markers: [
                                  if (_userLocationMarker != null) _userLocationMarker!
                                ]
                              ),
                            ],
                          ),
                          const Center(
                              child: Icon(
                                  Icons.location_on,
                                  color: Colors.deepPurpleAccent, size: 40
                              )
                          ),
                          Positioned(
                              bottom: 20,
                              right: 30,
                              left: 30,
                              child: CupertinoButton(
                                onPressed: () =>
                                {
                                  Navigator.pop(
                                      context, mapController.camera.center)
                                },
                                color: Colors.deepPurpleAccent,
                                child: Text(
                                    "Selecionar localização"
                                ),
                              )
                          )
                        ]
                    );
                  }
                }
              )
            ),
          ],
        ),
      ),
    );
  }


  void _updateUserPosition(){

    _positionStreamSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update location every 10 meters
      ),
    ).listen((Position position) {
      LatLng userLatLng = LatLng(position.latitude, position.longitude);
      _updateUserLocationMarker(userLatLng);
    });
  }

  Future<LatLng> _startLocation() async{
    if(widget.initialPosition != null){
      return widget.initialPosition!;
    }
    LatLng? userPosition = await LocationHandler.getCurrentPosition();
    return userPosition ?? _defaultLocation;
  }

  void _updateUserLocationMarker(LatLng position) async{
    _userLocationMarker = Marker(
      point: position,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.circle,
            size: 30,
            color: Colors.blue.withOpacity(0.6),
          ),
          const Icon(
            Icons.circle,
            size: 20,
            color: Colors.blue,
          ),
        ],
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }


}
