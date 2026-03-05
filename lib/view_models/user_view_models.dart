import 'package:app5_mvvm/config/app_logger.dart';
import 'package:app5_mvvm/models/user_model.dart';
import 'package:app5_mvvm/repositories/user_repository.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepository _userRepository;

  UserViewModel(this._userRepository);

  static const String _prefixLog = "[UserViewModel]";

  //Les variables d'etats privees
  bool _estEnChargement = false;
  String? _erreurMessage;
  List<UserModel> _tousLesUtilisateurs = [];

  //Les variables d'etats publiques
  bool get isLoading => _estEnChargement;
  String? get errorMessage => _erreurMessage;
  List<UserModel> get tousLesUtilisateurs =>
      List.unmodifiable(_tousLesUtilisateurs);

  //Methodes pour intention des utilisateurs
  Future<void> chargerUtilisateurs() async {
    AppLogger.info("$_prefixLog => Debut de chargement utilisateurs");
    _estEnChargement = true;
    _erreurMessage = null;
    notifyListeners();
    try {
      _tousLesUtilisateurs.clear();
      _tousLesUtilisateurs = await _userRepository.fetchAllUsers();
    } catch (e) {
      AppLogger.erreur(
        "$_prefixLog => Erreur lors du chargement des utilisateurs",
      );
      _erreurMessage = "Erreur lors du chargement des utilisateurs";
    } finally {
      _estEnChargement = false;
      notifyListeners();
    }
  }
}
