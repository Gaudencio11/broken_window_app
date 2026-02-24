import 'package:app_report_city_problems/Database/user_database.dart';
import 'package:app_report_city_problems/Database/user_token_database.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/service/form_service.dart';
import 'package:app_report_city_problems/service/user_service.dart';
import 'package:dio/dio.dart';

class UserController{

  final FormService formService = FormService();
  final UserTokenDatabase _userTokenDatabase = UserTokenDatabase();
  final UserDatabase _userDatabase = UserDatabase();
  final UserService _userService = UserService();

  Future<User> storeUser() async{

    final userSession = await _getUserSession();
    Response response = await _userService.getUser(userSession);
    User user = User.fromMap(response.data);

    await _userDatabase.deleteUser();
    await _userDatabase.insertUser(user);
    return user;
  }

  Future<void> updateUser(User user) async{

    final userSession = await _getUserSession();
    Response response = await _userService.update(user, userSession);
    User updatedUser = User.fromMap(response.data);

    await _userDatabase.deleteUser();
    await _userDatabase.insertUser(updatedUser);
  }

  Future<User> getUser()async{

    User? user = await  _userDatabase.getUser();

    if(user != null){
      return user;
    }
    return storeUser();
  }

  Future<void> remove() async{
    await _userDatabase.deleteUser();
  }

  Future<UserSession> _getUserSession() async {
    final userSession = await _userTokenDatabase.getSession();
    if (userSession == null) {
      throw UnauthorizedException();
    }
    return userSession;
  }

}