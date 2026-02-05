class ConstructionDto // Récupère les données dans la base de données
{ 
  // Attributs publics
  final int id;
  final String nom;
  final String chefProjet;
  final double budget;
  final String localisation;
  final String dateDebut;
  final String dateFin;
  final String statut;

  ConstructionDto({
    required this.id,
    required this.nom,
    required this.chefProjet,
    required this.budget,
    required this.localisation,
    required this.dateDebut,
    required this.dateFin,
    required this.statut,
  });

  factory ConstructionDto.fromJson(Map<String, dynamic> json) {
    return ConstructionDto(
      id: json['id'],
      nom: json['nom'], // On utilise 'nom' de l'API
      chefProjet: json['chefProjet'], // On simule avec chefProjet
      budget: json['budget'] , // Simulation du budget basée sur l'id
      localisation: json['localisation'], // Localisation par défaut
      dateDebut: json['dateDebut'], // Date simulée
      dateFin: json['dateFin'], // Date simulée
      statut: json['statut'], // Utilise 'completed' de l'API
    );
  }


  Map<String, dynamic> toJson(ConstructionDto constructionDto) {
    return {
      'id': constructionDto.id,
      'nom': constructionDto.nom,
      'chefProjet': constructionDto.chefProjet,
      'budget': constructionDto.budget,
      'localisation': constructionDto.localisation,
      'dateDebut': constructionDto.dateDebut,
      'dateFin': constructionDto.dateFin,
      'statut': constructionDto.statut,
    };
  }
}