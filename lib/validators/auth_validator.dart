import 'package:app_report_city_problems/validators/generic_validator.dart';

class AuthValidator{



  static String? emailValidator(String? email){

    String? validator = GenericValidator.presentRequiredStringValidator(email);
    if(validator != null) {return validator;}

    if(!email!.contains("@") || email.length < 5 || !email.contains(".")){
      return "O email é inválido";
    }
    return null;
  }

  static String? cpfValidator(String? cpf){

    String? validator = GenericValidator.presentRequiredStringValidator(cpf);
    if(validator != null) {return validator;}

    if(cpf!.length != 11){
      return "O Cpf é inválido";
    }
    return null;
  }

  static String? passwordValidator(String? password){

    String? validator = GenericValidator.presentRequiredStringValidator(password);
    if(validator != null) {return validator;}

    final specialCharacterRegex = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
    final numberRegex = RegExp(r'[0-9]');
    final upperCaseRegex = RegExp(r'[A-Z]');

    if(password!.length < 8){
      return "A senha é pequena demais";
    }
    if (!specialCharacterRegex.hasMatch(password)) {
      return 'A senha precisa conter ao menos um caracter especial (!@#%&)';
    }
    if (!numberRegex.hasMatch(password)) {
      return 'A senha precisa conter ao menos um número';
    }
    if (!upperCaseRegex.hasMatch(password)) {
      return 'A senha precisa conter ao menos uma letra maiúscula';
    }
    return null;
  }

  static String? repeatPasswordValidator(String? firsPassword, String? secondPassword){

    String? validator = GenericValidator.presentRequiredStringValidator(secondPassword);
    if(validator != null) {return validator;}

    if(firsPassword != secondPassword){
      return "As senhas precisam ser iguais";
    }
    return null;
  }

  static String? invite(String? invite){

    String? validator = GenericValidator.presentRequiredStringValidator(invite);
    if(validator != null) {return validator;}

    if(invite!.length != 4){
      return "Convite Inválido";
    }
    return null;
  }
}