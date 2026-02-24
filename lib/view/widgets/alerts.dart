import 'package:app_report_city_problems/controller/authentication_controller.dart';
import 'package:app_report_city_problems/main.dart';
import 'package:flutter/material.dart';

class Alerts{

  static void expiredUserSession(BuildContext context){

    final AuthenticationController authenticationController = AuthenticationController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sessão Expirada'),
          content: const Text('Você será redirecionado para a tela de login.'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () async {
                await authenticationController.logout();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (BuildContext context) => const MyApp()),
                      (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        );
      },
    );
  }

  static void generalDialog(BuildContext context, String message){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Algo de errado aconteceu"),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}