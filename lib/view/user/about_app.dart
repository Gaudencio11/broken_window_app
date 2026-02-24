import 'package:app_report_city_problems/controller/authentication_controller.dart';
import 'package:app_report_city_problems/controller/user_controller.dart';
import 'package:app_report_city_problems/exception/connection_exception.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/main.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/view/user/edit_profile.dart';
import 'package:app_report_city_problems/view/widgets/alerts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/*class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}*/

class AboutApp extends StatelessWidget {
  const AboutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        /*middle: Text(
          "Sobre o Aplicativo",
          style: TextStyle(
              fontSize: 20
          ),
        ),*/
        backgroundColor: Colors.white,
        border: null,

      ),

      child: Column(
        children: [
          Expanded(
            child: Material(
              color: Colors.white,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                          child: SizedBox(
                            width: 100,
                            height: 150,
                            child: Image.asset('assets/images/janela_quebrada_4.png', fit: BoxFit.fitHeight),
                          )
                      ),
                      SizedBox(height: 20),
                      const Center(
                        child: Text("Janela Quebrada", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),),
                      ),
                      SizedBox(height: 20),
                      const Center(
                        child: Text(
                          '    O nome Janela Quebrada foi inspirado na teoria homônima proposta por James Q. Wilson e George Kelling em 1982.'
                          ' Essa teoria sugere que pequenos sinais de desordem e negligência,'
                          ' como uma janela quebrada, podem desencadear o aumento da criminalidade em uma área.\n\n'
                          '    Assim, este projeto nasceu de uma inquietação diante de pequenos problemas urbanos que permanecem sem solução. Enfrentamos diariamente calçadas irregulares'
                          ' buracos nas ruas e postes apagados, sem qualquer perspectiva de quando serão consertados. Há um sentimento generalizado de impotência entre a população, que'
                          ' carece de ferramentas práticas para transformar o ambiente em que vive sem comprometer sua rotina. Além disso, há uma crescente falta de pertencimento a uma comunidade,'
                          ' a nossa própria cidade e bairro.\n\n'
                          'Queremos mudar isso.',
                          style: TextStyle(fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: 40),
                      const Center(
                        child: Text("For God's Glory", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

