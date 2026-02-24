import 'package:app_report_city_problems/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';

class Utils {

  void expiredUserSession(BuildContext context){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sessão Expirada'),
          content: const Text('Você será redirecionado para a tela de login.'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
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

  //REmove from here
  static void showDatePicker(
    BuildContext context,
    {required Widget child,required VoidCallback onClicked}
  ){
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          child,
        ],
        cancelButton: CupertinoActionSheetAction(
          child: Text('Pronto'),
          onPressed: onClicked, //check later a non void callback
        ),
      ),
    );
  }

  //Remove from here
  static InputDecoration cupertinoInputStyle({required String hintText, IconData? icon}){
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        color: Colors.grey[400],
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 12.0,
        horizontal: 16.0,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(
          color: Colors.grey[400]!,
          width: 0.5,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(
          color: Colors.grey[400]!,
          width: 0.5,
        ),
      ),
      suffixIcon: icon != null
          ? Icon(
        icon,
        color: Colors.grey,
      )
          : null,
      counterText: '',
    );
  }

  static InputDecoration cupertinoPasswordStyle({required Function() changeVisibility, required bool isPasswordVisible}){
    return InputDecoration(
      hintText: 'Senha',
      hintStyle: TextStyle(
        color: Colors.grey[400],
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 12.0,
        horizontal: 16.0,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(
          color: Colors.grey[400]!,
          width: 0.5,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(
          color: Colors.grey[400]!,
          width: 0.5,
        ),
      ),
      suffixIcon: IconButton(
        onPressed: changeVisibility,
        icon: Icon(isPasswordVisible
            ? Icons.visibility
            : Icons.visibility_off
        ),
      ),
      counterText: '',
    );
  }

  static String formatDateAsDDMMYYYY(DateTime? dateTime){
    if(dateTime == null){
      return '';
    }
    return "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
  }
}