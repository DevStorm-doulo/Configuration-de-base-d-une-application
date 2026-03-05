class UserModel {
  int _identifiantUser;
  String _nomCompletUser;
  String _emailUser;
  String _entrepriseUser;

  UserModel({
    required int identifiantUser,
    required String nomCompletUser,
    required String emailUser,
    required String entrepriseUser,
  }) : _identifiantUser = identifiantUser,
       _nomCompletUser = nomCompletUser,
       _emailUser = emailUser,
       _entrepriseUser = entrepriseUser {
    _validationIdentifiantUser(identifiantUser);
    _validationEmailUser(emailUser);
    _validationNomCompletUser(nomCompletUser);
    _validationEntrepriseUser(entrepriseUser);
  }
  // les methodes de validation (statiques et privees)
  static void _validationIdentifiantUser(int identifiantUser) {
    if (identifiantUser < 0) {
      throw Exception("L'identifiant doit etre superieur a 0");
    }
  }

  static void _validationNomCompletUser(String nomCompletUser) {
    if (nomCompletUser.isEmpty) {
      throw Exception("Le nom complet doit etre non vide");
    }
  }

  static void _validationEmailUser(String emailUser) {
    if (emailUser.trim().contains('@')) {
      throw Exception("L'email doit etre non vide");
    }
  }

  static void _validationEntrepriseUser(String entrepriseUser) {
    if (entrepriseUser.isEmpty) {
      throw Exception("L'entreprise doit etre non vide");
    }
  }

  //les getters pour les attributs
  int get identifiantUser => _identifiantUser;
  String get nomCompletUser => _nomCompletUser;
  String get emailUser => _emailUser;
  String get entrepriseUser => _entrepriseUser;

  //Methodes metiers

  void mettreAJourEmailUser(String nouvelEmail) {
    _validationEmailUser(nouvelEmail);
    _emailUser = nouvelEmail;
  }

  void mettreAJourNomComplet(String nouveauNom) {
    _validationNomCompletUser(nouveauNom);
    _nomCompletUser = nouveauNom;
  }

  void mettreAJourEntreprise(String nouvelleEntreprise) {
    _validationEntrepriseUser(nouvelleEntreprise);
    _entrepriseUser = nouvelleEntreprise;
  }
}
