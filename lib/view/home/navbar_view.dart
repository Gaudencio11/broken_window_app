import 'package:app_report_city_problems/view/user/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

Widget navbarWidget(BuildContext context, Widget? filter){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      CupertinoButton(
        onPressed: (){
          Navigator.of(context, rootNavigator: true).push(
              CupertinoPageRoute(builder: (context) => const Profile())
          );
        },
        child: const Icon(
          CupertinoIcons.person_alt_circle,
          size: 35,
          color: Colors.grey,
        ),
      ),
      filter ?? Container(),
    ],
  );
}