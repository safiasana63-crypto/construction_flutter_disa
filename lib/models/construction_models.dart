class ConstructionModel {
  final int _id;
  String _nom;
  String _chefProjet;
  double _budget;
  String _localisation;
  String _dateDebut;
  String _dateFin;
  String _statut;

  ConstructionModel({
    required int id,
    required String nom,
    required String chefProjet,
    required double budget,
    required String localisation,
    required String dateDebut,
    required String dateFin,
    required String statut,
  })  : _id = id,
        _nom = nom,
        _chefProjet = chefProjet,
        _budget = budget,
        _localisation = localisation,
        _dateDebut = dateDebut,
        _dateFin = dateFin,
        _statut = statut {
    // Règles métier
    _validationId(_id);
    _validationNom(_nom);
    _validationChefProjet(_chefProjet);
    _validationBudget(_budget);
    _validationLocalisation(_localisation);
    _validationStatut(_statut);
  }

  _validationId(int id) {
    if (id < 0) {
      throw Exception("L'identifiant ne peut pas être inférieur à zéro");
    }
  }

  _validationNom(String nom) {
    if (nom.trim().isEmpty) {
      throw Exception("Le nom du projet ne doit pas être vide");
    }
    if (nom.trim().length < 3) {
      throw Exception("Le nom du projet doit contenir au moins 3 caractères");
    }
  }

  _validationChefProjet(String chefProjet) {
    if (chefProjet.trim().isEmpty) {
      throw Exception("Le nom du chef de projet ne doit pas être vide");
    }
  }

  _validationBudget(double budget) {
    if (budget < 0) {
      throw Exception("Le budget ne peut pas être négatif");
    }
    if (budget == 0) {
      throw Exception("Le budget doit être supérieur à zéro");
    }
  }

  _validationLocalisation(String localisation) {
    if (localisation.trim().isEmpty) {
      throw Exception("La localisation ne doit pas être vide");
    }
  }

  _validationStatut(String statut) {
    List<String> statutsValides = [
      "En cours",
      "Terminé",
      "En pause",
      "Annulé",
      "Planifié"
    ];
    if (!statutsValides.contains(statut)) {
      throw Exception(
          "Le statut doit être : En cours, Terminé, En pause, Annulé ou Planifié");
    }
  }

  // Les getters
  int get id => _id;
  String get nom => _nom;
  String get chefProjet => _chefProjet;
  double get budget => _budget;
  String get localisation => _localisation;
  String get dateDebut => _dateDebut;
  String get dateFin => _dateFin;
  String get statut => _statut;

  // Les méthodes métier
  void changerNom(String nouveauNom) {
    _validationNom(nouveauNom);
    _nom = nouveauNom;
  }

  void changerChefProjet(String nouveauChefProjet) {
    _validationChefProjet(nouveauChefProjet);
    _chefProjet = nouveauChefProjet;
  }

  void changerBudget(double nouveauBudget) {
    _validationBudget(nouveauBudget);
    _budget = nouveauBudget;
  }

  void changerLocalisation(String nouvelleLocalisation) {
    _validationLocalisation(nouvelleLocalisation);
    _localisation = nouvelleLocalisation;
  }

  void changerStatut(String nouveauStatut) {
    _validationStatut(nouveauStatut);
    _statut = nouveauStatut;
  }

  void changerDateDebut(String nouvelleDateDebut) {
    _dateDebut = nouvelleDateDebut;
  }

  void changerDateFin(String nouvelleDateFin) {
    _dateFin = nouvelleDateFin;
  }
}
