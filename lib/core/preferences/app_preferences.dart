import 'package:app5_mvvm/config/app_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  //La method init
 static late SharedPreferences prefs ; 
 

 static Future<void> init() async {
    //initialiser les prferences de l'application
   AppLogger.info("initialisation des preferences de l'application...");
    prefs = await SharedPreferences.getInstance();
  }

  //Methode pour obtenir une preferences
 static String? getString(String key){
    final result = prefs.getString(key);
    return result ; 
  }
}