import 'package:app_report_city_problems/view/home/navbar_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Interactions extends StatefulWidget {
  const Interactions({super.key});

  @override
  State<Interactions> createState() => _InteractionsState();
}

class _InteractionsState extends State<Interactions> {

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Interações",
          style: TextStyle(
              fontSize: 20
          ),
        ),
        backgroundColor: Colors.white,
        border: null,

      ),

      child: Material(
        color: Colors.white,
          child: Column(
            children: [
              navbarWidget(context, null),
              const Spacer(),
              Text(
                'Disponível em breve!',
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.grey[400]
                ),
              ),
              const Spacer(),
            ],
          )
      ),
    );
  }

}