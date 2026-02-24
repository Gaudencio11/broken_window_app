class LoginCredentials{

  String email;
  String password;

  LoginCredentials({
    required this.email,
    required this.password,
  });

  //receiving from API
  LoginCredentials.fromMap(Map<String, dynamic> map) : password = map["password"], email = map["email"];

  //Sending to API
  Map<String, dynamic> toMap(){
    return{
      "email": email,
      "password": password,
    };
  }
}