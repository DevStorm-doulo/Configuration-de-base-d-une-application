import 'package:app5_mvvm/models/user_model.dart';
import 'package:app5_mvvm/views/page_acceuil.dart';
import 'package:app5_mvvm/views/page_profil.dart';
import 'package:app5_mvvm/views/page_route_inconnue.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = "/";
  static const String routeProfil = "/pageprofil";
  static const String routeParametre = "/page-parametre";
  static const String routeInconnue = "/page-inconnue";

 static Route<dynamic>lesRoutesGenerees(RouteSettings settings){
    switch(settings.name){
      case routeInitiale:
      return MaterialPageRoute(builder: (context)=> const PageAcceuil());

      case routeProfil:
      return MaterialPageRoute(
        builder: (context){
        if(settings.arguments != null && settings.arguments is UserModel){
        return PageProfil(user: settings.arguments as UserModel);
        }
        else{ 
        return PageRouteInconnue(message: "paramétre invalide ");
        }
      });

      default:
      return MaterialPageRoute(builder: (context)=>const PageRouteInconnue(message: "page introuvable"));
    }
  }

  static Route <dynamic> siLaRouteEstInconnue (RouteSettings settings){
    return MaterialPageRoute(builder: (context)=> PageRouteInconnue(message: settings.arguments as String),
    );
  }
}