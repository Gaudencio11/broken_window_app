import 'dart:async';
import 'package:app_report_city_problems/constants.dart';
import 'package:app_report_city_problems/controller/post_controller.dart';
import 'package:app_report_city_problems/exception/connection_exception.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/enums/vote_type.dart';
import 'package:app_report_city_problems/model/map_filter.dart';
import 'package:app_report_city_problems/model/post.dart';
import 'package:app_report_city_problems/model/post_votes.dart';
import 'package:app_report_city_problems/utils/location_handler.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:app_report_city_problems/view/widgets/alerts.dart';
import 'package:app_report_city_problems/view/home/navbar_view.dart';
import 'package:app_report_city_problems/view/home/widgets/map_button_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'dart:io';

class MapView extends StatefulWidget {
  final LatLng? position;

  const MapView({super.key, this.position});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {

  MapController mapController = MapController();
  final _defaultLocation = const LatLng(-7.119523, -34.842475);
  final defaultZoom = 18.0;
  LatLng? _userLocation;
  Future<LatLng>? _futureInitialLocation;
  Marker? _userLocationMarker;
  StreamSubscription<Position>? _positionStreamSubscription;

  bool isUpButtonActive = false;
  bool isDownButtonActive = false;
  VoteType? userVote;

  List<Marker> _pinMarks = [];
  List<Marker> _temporaryPinMark = [];
  List<Marker> _buttonCardMarks = [];

  final PostController _postController = PostController();

  PostController postController = PostController();
  late Future<PostVotes> _futurePostVotes;
  late Post _post;
  late Future<File>? _futureImage; //check this later
  bool _isPostOpen = false;

  final MapFilter _mapFilter = MapFilter();
  int? filterSelected;
  bool test = false;

  @override
  void initState() {
    super.initState();
    _futureInitialLocation = _startLocation();
    _updateUserPosition();
    _fetchMapPins();
  }

  @override
  void dispose() {
    _positionStreamSubscription?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant MapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.position != oldWidget.position) {
      _centerMap(widget.position ?? _defaultLocation, const Offset(0, 100));
      _fetchMapPins();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Mapa",
          style: TextStyle(fontSize: 20),
        ),
        backgroundColor: Colors.white,
        border: null,
      ),
      child: Material(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            navbarWidget(context, null),
            Expanded(
              child: FutureBuilder<LatLng>(
                future: _futureInitialLocation,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return  Center(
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
                            onLongPress: (tapPosition, position) =>  _onLongPress(position),
                            onTap: (tapPosition, position) => _onTap(),
                          ),
                          children: [
                            TileLayer(
                              urlTemplate:
                              "https://api.tomtom.com/map/1/tile/basic/main/{z}/{x}/{y}.png?key=${Constants.TOMTOM_API_KEY}",
                            ),
                            MarkerLayer(
                              markers: [
                                ..._pinMarks,
                                ..._temporaryPinMark,
                                ..._buttonCardMarks,
                                if (_userLocationMarker != null) _userLocationMarker!,
                              ],
                            ),

                          ],
                        ),
                        if(_userLocation != null) Positioned(
                            right: 10,
                            bottom: 105,
                            child: SizedBox(
                              width: 40,
                              height: 40,
                              child: CupertinoButton(
                                minSize: 0,
                                padding: EdgeInsets.zero,
                                onPressed: () => _centerMap(_userLocation!, const Offset(0, 0)),
                                color: Colors.white,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Icon(
                                      Icons.circle,  // Outer circle for target effect
                                      size: 30,
                                      color: Colors.blue.withOpacity(0.3),
                                    ),
                                    Icon(
                                      Icons.circle,  // Middle circle for target effect
                                      size: 20,
                                      color: Colors.blue.withOpacity(0.6),
                                    ),
                                    const Icon(
                                      Icons.circle,  // Inner circle for user location
                                      size: 10,
                                      color: Colors.blue,
                                    ),
                                  ],
                                ),
                              ),
                            )
                        ),
                          Positioned(
                            right: 10,
                            bottom: 60,
                            child: SizedBox(
                              width: 40,
                              height: 40,
                              child: CupertinoButton(

                                minSize: 0,
                                padding: EdgeInsets.zero,
                                onPressed: () => _fetchMapPins(),
                                color: Colors.white,
                                child: const Icon(
                                  Icons.refresh,
                                  color: Colors.deepPurpleAccent,
                                ),
                              ),
                            )
                        ),
                        if(_isPostOpen)
                          Padding(
                            padding: const EdgeInsets.only(top: 40),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: SizedBox(
                                height: 330,
                                width: 270,
                                child: Card(
                                  color: Colors.white,
                                  elevation: 0.0,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        left: 0,
                                        top: 0,
                                        child: Container(
                                            height: 100,
                                            width: 270,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5.0),
                                            ),
                                            child:FutureBuilder<File>(
                                              future: _futureImage,
                                              builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
                                                if (snapshot.connectionState == ConnectionState.waiting) {
                                                  return const Center(child: CircularProgressIndicator());
                                                }
                                                if (snapshot.hasError || !snapshot.hasData) {
                                                  return const Center(child:Icon(Icons.camera_alt_outlined));
                                                }
                                                File file = File(snapshot.data!.path);
                                                if (!file.existsSync() || file.lengthSync() <= 0) {
                                                  return const Center(child:Icon(Icons.camera_alt_outlined));
                                                }
                                                return Image.file(
                                                  file,
                                                  fit: BoxFit.cover,
                                                  height: 170,
                                                  width: 100,
                                                );
                                              },
                                            )
                                        ),
                                      ),
                                      Positioned(
                                        top: 0,
                                        right: 0,
                                        child: CupertinoButton(
                                          padding: EdgeInsets.zero,
                                          onPressed: _cleanTemporaryMarks,
                                          child: const Icon(CupertinoIcons.xmark_circle, color: Colors.white),
                                        ),
                                      ),
                                      Positioned(
                                        left: 0,
                                        top: 100,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                                          child: Text(
                                            _post.problemTypeName ?? '',
                                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                          ),
                                        )
                                      ),
                                      Positioned(
                                        left: 0,
                                        top: 122,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                                          width: 260,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "@${_post.nickname}",
                                                style: TextStyle(fontSize: 11,  color: Colors.grey),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.fromLTRB(3, 0, 3, 0),
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      Utils.formatDateAsDDMMYYYY(DateTime.parse(_post.date)),
                                                      style: TextStyle(fontSize: 11,  color: Colors.grey),
                                                    ),
                                                    const SizedBox(width: 5), // Space between the text and icon
                                                    Icon(Icons.calendar_month_rounded, size: 12, color: Colors.grey),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ),
                                      Positioned(
                                          left: 0,
                                          top: 140,
                                          child: Container(
                                            width: 260,
                                            padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                                            child: Text(
                                              _post.address,
                                              maxLines: 2,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          )
                                      ),
                                      Positioned(
                                          left: 0,
                                          top: 180,
                                          child: Container(
                                              height: 80,
                                              width: 260,
                                              padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                                              child: Text(
                                                _post.description,
                                                maxLines: 4,
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 13,
                                                    overflow: TextOverflow.ellipsis
                                                ),
                                              )
                                          )
                                      ),
                                      Positioned(
                                          left: 0,
                                          bottom: 0,
                                          child: Container(
                                            width: 250,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                FutureBuilder<PostVotes>(
                                                  future: _futurePostVotes,
                                                  builder: (context, snapshot) {
                                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                                      return const Center(child: CircularProgressIndicator());
                                                    } else if (snapshot.hasError) {
                                                      print(snapshot.error);
                                                      return const Center(child: Text('Erro ao Buscar Votos'));
                                                    } else {
                                                      PostVotes postVotes = snapshot.data!;
                                                      userVote = postVotes.userVote;
                                                      return Row(
                                                        children: [
                                                          Container(
                                                            child: TextButton.icon(
                                                              onPressed: () {
                                                                _vote(VoteType.up, _post.id);
                                                              },
                                                              label: Text(
                                                                postVotes.voteUpNumber.toString(),
                                                                style: const TextStyle(fontSize: 11),
                                                              ),
                                                              icon: Icon(
                                                                CupertinoIcons.chevron_up,
                                                                size: 14,
                                                                color: Colors.green[400],
                                                              ),
                                                              style: TextButton.styleFrom(
                                                                backgroundColor: (userVote == VoteType.up) ? Colors.purple[50] : null,
                                                              ),
                                                            ),
                                                          ),
                                                          Container(
                                                            child: TextButton.icon(
                                                              onPressed: () {
                                                                _vote(VoteType.down, _post.id);
                                                              },
                                                              label: Text(
                                                                postVotes.voteDownNumber.toString(),
                                                                style: const TextStyle(fontSize: 11),
                                                              ),
                                                              icon: const Icon(
                                                                CupertinoIcons.chevron_down,
                                                                size: 14,
                                                                color: Colors.redAccent,
                                                              ),
                                                              style: TextButton.styleFrom(
                                                                backgroundColor: (userVote == VoteType.down) ? Colors.purple[50] : null,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    }
                                                  },
                                                ),

                                                Container(
                                                    padding: EdgeInsets.all(4.0),
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(10),
                                                        color: _post.isResolved() ? Colors.green[400] : Colors.redAccent),
                                                    child: Text(
                                                      _post.isResolved() ? "Resolvido" : "Não Resolvido",
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                      ),
                                                    )
                                                ),
                                              ],
                                            ),
                                          )
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  }
                },
              )
            ),
          ],
        ),
      ),
    );
  }

  void _updateUserLocationMarker(LatLng position) async{
    _userLocationMarker = Marker(
      point: position,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.circle,  // Middle circle for target effect
            size: 30,
            color: Colors.blue.withOpacity(0.6),
          ),
          const Icon(
            Icons.circle,  // Inner circle for user location
            size: 20,
            color: Colors.blue,
          ),
        ],
      ),
    );
    _userLocation = position;
    if (mounted) {
      setState(() {});
    }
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
    if(widget.position != null){
      return widget.position!;
    }
    LatLng? userPosition = await LocationHandler.getCurrentPosition();
    return userPosition ?? _defaultLocation;
  }

  void _onLongPress(LatLng position) async {

    var newPinMarker = _createPinMark(
        position: position,
        postId: 0,
    );
    var newButtonCardMark = MapButtonCard.createButtonMark(position: position, context: context, cleanMark: _cleanTemporaryMarks);

    _centerMap(position, const Offset(0, 100));

    _cleanTemporaryMarks();
    setState(() {

      _buttonCardMarks.add(newButtonCardMark);
      _temporaryPinMark.add(newPinMarker);
    });
  }

  void _onTap(){
    _cleanTemporaryMarks();
  }

  void _centerMap(LatLng position, Offset offset) {
    mapController.move(position, defaultZoom, offset: offset);
  }

  void _openPostCard(LatLng position, int postId) async{

    try{
      _cleanTemporaryMarks();

      var newPinMarker = _createPinMark(
          position: position,
          postId: 0,
          size: 50,
          color: Colors.green[400]
      );

      setState(() {
        _temporaryPinMark.add(newPinMarker);
      });

      _post  = await _postController.getPost(postId);

      setState(() {
        _isPostOpen = true;
      });

      _futurePostVotes = postController.getVotes(postId);

      if(_post.imagePath != null){
        _futureImage = _postController.downloadImage(_post.imagePath!);
      }else{
        _futureImage = null;
      }

      setState(() {});
    }on UnauthorizedException catch(e){
      Alerts.expiredUserSession(context);
    }on ConnectionException catch(e){
      Alerts.generalDialog(context, e.message);
    }on InternalServerException catch(e){
      Alerts.generalDialog(context, e.message);
    }

  }

  void _cleanTemporaryMarks() {
    setState(() {
      _isPostOpen = false;
      _buttonCardMarks.clear();
      _temporaryPinMark.clear();
    });
  }

  void _fetchMapPins() async{

    try{
      List mapPinList = await _postController.getMapPins(_mapFilter);

      _pinMarks.clear();
      _pinMarks = mapPinList.map((item) {
        return _createPinMark(
          position: item.position,
          postId: item.postId,
        );
      }).toList();

      setState(() {});
    }on UnauthorizedException catch(e){
      Alerts.expiredUserSession(context);
    }on ConnectionException catch(e){
      Alerts.generalDialog(context, e.message);
    }on InternalServerException catch(e){
      Alerts.generalDialog(context, e.message);
    }
  }

  Marker _createPinMark({
    required LatLng position,
    required int postId,
    double? size,
    Color? color
  }){
    return Marker(
      alignment: const Alignment(0, -0.18),
      width: size != null ? size * 2 : 80.0,
      height: size != null ? size * 2 : 80.0,
      point: position,
      child: CupertinoButton(
        onPressed: () {
          _centerMap(position, const Offset(0, 100));
          _openPostCard(position, postId);
        },
        child: Icon(Icons.location_on, color: color ?? Colors.deepPurpleAccent, size: size ?? 40),
      ),
    );
  }

  void _vote(VoteType voteType, int postId) async{
    if(voteType == userVote){
      return;
    }

    setState(() {
      _futurePostVotes = postController.vote(postId, voteType);
    });
  }
}
