import 'package:app_report_city_problems/controller/authentication_controller.dart';
import 'package:app_report_city_problems/controller/user_controller.dart';
import 'package:app_report_city_problems/exception/connection_exception.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/main.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/view/user/about_app.dart';
import 'package:app_report_city_problems/view/user/edit_profile.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:app_report_city_problems/view/widgets/alerts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  final AuthenticationController _authenticationController = AuthenticationController();
  final UserController _userController = UserController();

  late Future<User> _futureUser;

  @override
  void initState() {
    super.initState();
    _futureUser = _getUser();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Seu Perfil",
          style: TextStyle(
              fontSize: 20
          ),
        ),
        backgroundColor: Colors.white,
        border: null,

      ),

      child: Material(
        color: Colors.white,
        child: Container(
          padding: const EdgeInsets.fromLTRB(60, 30, 60, 0),
          child: Center(
            child: Column( //aumentar espaçamento
              crossAxisAlignment: CrossAxisAlignment.center, // Alinhamento horizontal

              children: [

                Container(
                  child: const Icon(
                    CupertinoIcons.person,
                    size: 40,
                  ),
                ),
                FutureBuilder<User>(
                  future: _futureUser,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return  Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Erro ao Puxar dados'));
                    } else {
                      User user = snapshot.data as User;

                      return Column(
                        children: [
                          Container(
                            child: Text(
                              "${user.fullName}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Container(
                            child: Text(
                              "@${user.nickname}",
                            ),
                          ),
                          Container(
                            child: Text(
                              "${user.cityName} | ${user.neighborhoodName}",
                            ),
                          ),
                          Container(
                            child: Text(
                              "Ativo desde: ${user.creationDate != null ? Utils.formatDateAsDDMMYYYY(DateTime.parse(user.creationDate!)) : 'erro'}",
                            ),
                          ),
                          Container(
                            child: Text(
                              "Postagens Realizadas: ${user.numberOfPosts}",
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
                FutureBuilder<User>(
                  future: _futureUser,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return  Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return editUserButton(null);
                    } else {
                      User user = snapshot.data as User;
                      if(user.id == null){
                        return editUserButton(null);
                      }

                      return editUserButton(user);
                    }
                  },
                ),

                Center(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(0,15,0,15),
                    height: 0.5,
                    color: Colors.grey,
                  ),
                ),
                Center(
                  child: CupertinoButton(
                    onPressed: () => {
                      Navigator.of(context).push(
                        CupertinoPageRoute(builder: (context) => const AboutApp())
                      ),
                    },

                    padding: const EdgeInsets.fromLTRB(0,15,0,15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(0,0,10,0),
                              child: const Icon(
                                Icons.window_sharp,
                                size: 20,
                                color: Colors.black,
                              ),
                            ),
                            const Text(
                              'Sobre o Janela Quebrada',
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          CupertinoIcons.chevron_forward,
                          size: 20,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: CupertinoButton(
                    onPressed: () async => {
                      await _authenticationController.logout(),
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (BuildContext context) => const MyApp()),
                              (Route<dynamic> route) => false
                      ),
                    },
                    padding: const EdgeInsets.fromLTRB(0,0,0,0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(0,0,10,0),
                              child: const Icon(
                                CupertinoIcons.square_arrow_left,
                                size: 20,
                                color: Colors.redAccent,
                              ),
                            ),
                            const Text(
                              'Sair',
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          CupertinoIcons.chevron_forward,
                          size: 20,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<User> _getUser()async{

    try{
      _futureUser = _userController.getUser();
      return _futureUser;
    }on UnauthorizedException catch(e){
      Alerts.expiredUserSession(context);
    }on ConnectionException catch(e){
      Alerts.generalDialog(context, e.message);
    }on InternalServerException catch(e){
      Alerts.generalDialog(context, e.message);
    }

    return Future.value(User());
  }

  Widget editUserButton(User? user){
    return Center(
      child: CupertinoButton(
        onPressed: user != null ?
        () {
          Navigator.of(context).push(
              CupertinoPageRoute(builder: (context) => EditProfile(user: user))
          );
        }
        : null,
        padding: const EdgeInsets.fromLTRB(0,30,0,15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(0,0,10,0),
                  child: Icon(
                    CupertinoIcons.person_alt_circle,
                    size: 20,
                    color: user != null ? Colors.black : Colors.grey,
                  ),
                ),
                Text(
                  'Editar Perfil',
                  style: TextStyle(
                    color: user != null ? Colors.black : Colors.grey,
                  ),
                ),
              ],
            ),
            Icon(
              CupertinoIcons.square_pencil,
              size: 20,
              color: user != null ? Colors.black : Colors.grey,
            ),
          ],
        ),
      ),
    );

  }
}

