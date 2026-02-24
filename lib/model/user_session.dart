class UserSession{
  int userId;
  String token;

  UserSession({
    required this.userId,
    required this.token,
  });

  //receiving from API
  UserSession.fromMap(Map<String, dynamic> map) : userId = map["userId"], token = map["token"];

  //Sending to API
  Map<String, dynamic> toMap(){
    return{
      "userId": userId,
      "token": token,
    };
  }
}