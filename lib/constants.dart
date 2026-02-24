import 'package:flutter/foundation.dart';

class Constants{


  static const String DEV_URL = "http://localhost:8080";
  static const String PROD_URL = "";
  static const String BASE_URL = kDebugMode ? DEV_URL : PROD_URL;
  

  static const Duration TIMEOUT_DURATION = Duration(seconds: 10);
}