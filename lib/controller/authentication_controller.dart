import 'package:app_report_city_problems/Database/user_token_database.dart';
import 'package:app_report_city_problems/controller/user_controller.dart';
import 'package:app_report_city_problems/exception/bad_request_exception.dart';
import 'package:app_report_city_problems/model/confirm_email.dart';
import 'package:app_report_city_problems/model/login_credentials.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/model/user_session.dart';
import 'package:app_report_city_problems/service/authentication_service.dart';
import 'package:app_report_city_problems/service/form_service.dart';
import 'package:dio/dio.dart';

class AuthenticationController{

  final FormService formService = FormService();
  final UserTokenDatabase _userTokenDatabase = UserTokenDatabase();
  final AuthenticationService _authenticationService = AuthenticationService();

  final UserController _userController = UserController();


  Future <int?> login(LoginCredentials loginCredentials) async{


    Response response = await _authenticationService.login(loginCredentials);

    UserSession userSession = UserSession(
        userId: response.data["userId"], token: response.data["token"]);
    await _userTokenDatabase.deleteToken();
    await _userTokenDatabase.insertToken(userSession);

    return response.statusCode;
  }

  sendEmailConfirmation(String email) async{
    await _authenticationService.sendEmailConfirmation(email);
  }


  confirmEmail(ConfirmEmail confirmEmail) async{
    Response response = await _authenticationService.confirmEmail(confirmEmail);
    if(response.statusCode == 400){
      throw BadRequestException(response.data.toString());
    }
  }

  register(User user) async {
    Response response = await _authenticationService.register(user);

    if(response.statusCode == 400){
      throw BadRequestException(response.data.toString());
    }
  }

  logout() async{
    await _userController.remove();
    UserSession? userSession = await _userTokenDatabase.getSession();

    if(userSession == null){
      return;
    }

    await _userTokenDatabase.deleteToken();
    await _authenticationService.logout(userSession);
  }
}