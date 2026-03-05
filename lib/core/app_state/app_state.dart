import 'package:app5_mvvm/core/constant/app_constants.dart';
import 'package:app5_mvvm/core/preferences/app_preferences.dart';
import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
static final AppState _instance = AppState._internal();


//les variables d'etat de l'application privees
bool _estEnModeSombre = false ;

// Getters pour acceder aux variables d'etat
bool get estEnModeSombre  =>_estEnModeSombre;

// Variable de type Themode 
ThemeMode? themeMode ; 



AppState._internal();
factory AppState() => _instance ; 


void update (VoidCallback callback){
  callback();
  notifyListeners();
}

//Methode pour initialiser l'etat de l'application 
Future<void> initialiser() async{
  await AppPreferences.init();
  notifyListeners();
}
//Methode pour modifier le mode sombre
void basculer(){
  _estEnModeSombre =! _estEnModeSombre;
  //Enregistrer la preference du theme dans les preferences de l'application 
  String themePref = _estEnModeSombre
  ?AppConstants.themeSombre
  :AppConstants.themeClair;
  AppPreferences.prefs.setString(AppConstants.cleTheme, themePref);
  themeMode = themeChoisi();
  notifyListeners();
}

set estEnModeSombre(bool value){
  _estEnModeSombre = value ;
  notifyListeners();
}

//methode pour basculer entre le mode entre le mofe clair et sombre 
ThemeMode themeChoisi() {
  //Recuperer la preference  de theme depuis les preferences de l'application
  //la valeur 'sombre' ou 'clairs' ou 'null'

  String? themePref= AppPreferences.getString(AppConstants.cleTheme);
  if(themePref == AppConstants.themeSombre){
    return ThemeMode.dark;
  }else if(themePref == AppConstants.themeClair){
    return ThemeMode.light;
  }else {
    return ThemeMode.system;
  }
}
}