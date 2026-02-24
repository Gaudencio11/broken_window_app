class ConfirmEmail{

  String email;
  String code;

  ConfirmEmail({
    required this.email,
    required this.code,
  });

  //receiving from API
  ConfirmEmail.fromMap(Map<String, dynamic> map) : code = map["code"], email = map["email"];

  //Sending to API
  Map<String, dynamic> toMap(){
    return{
      "email": email,
      "code": code,
    };
  }
}