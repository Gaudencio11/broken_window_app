import 'package:app_report_city_problems/view/post/create_post.dart';
import 'package:app_report_city_problems/view/post/interactions.dart';
import 'package:app_report_city_problems/view/post/user_post_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:app_report_city_problems/view/home/map_view.dart';

import 'package:latlong2/latlong.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {

  late CupertinoTabController _tabController;
  LatLng? _location;

  @override
  void initState() {
    super.initState();
    _tabController = CupertinoTabController(initialIndex: 2);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void navigateToTab(int index) {
    _tabController.index = index;
  }

  void navigateToMap(LatLng? location) {
    _location = location;
    _tabController.index = 1;
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      backgroundColor: Colors.white,
      controller: _tabController,
      tabBar: CupertinoTabBar(
        currentIndex: 2,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.tray),
            label: "Interações"
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.map),
            label: "Mapa"
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.add_circled),
            label: "Adicionar"
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.list_bullet),
            label: "Suas Postagens"
          ),
        ],
      ),
      tabBuilder: (BuildContext context, int index) {
        switch(index){
          case 0:
            return CupertinoTabView(
              builder: (context) => Interactions(),
            );
          case 1:
            return CupertinoTabView(
              builder: (context) => MapView(position: _location),
            );
          case 2:
            return CupertinoTabView(
              builder: (context) => CreatePost(),
            );
          case 3:
            return CupertinoTabView(
              builder: (context) => UserPostList(),
            );
          default:
            return CupertinoTabView(
              builder: (context) => MapView(position: _location),
            );
        }
      },
    );
  }
}