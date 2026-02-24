import 'package:app_report_city_problems/Database/user_token_database.dart';
import 'package:app_report_city_problems/view/auth/login.dart';
import 'package:app_report_city_problems/view/home/home.dart';
import 'package:app_report_city_problems/view/home/map_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  final UserTokenDatabase _userTokenDatabase = UserTokenDatabase();

  Future<bool> isAuthenticated() async{
    //Conferir na api se o token eh válido
    var token = await _userTokenDatabase.getSession();
    return token != null;
  }

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: FutureBuilder<bool>(
        future: isAuthenticated(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(
                child: SizedBox(
                  width: 100,
                  height: 150,
                  child: Image.asset('assets/images/janela_quebrada_4.png', fit: BoxFit.fitHeight),
                )
              )
            );
          }else {
            return snapshot.data == true ? const Home() : const Login();
          }
        },
      ),
    );
  }
}

