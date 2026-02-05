// Sans utilisation de provider

import 'package:app_mvvm_construction/repository/construction_repository.dart';
import 'package:app_mvvm_construction/models/construction_models.dart';

class ConstructionViewModel {
  final ConstructionRepository repository; // Polymorphisme

  ConstructionViewModel(this.repository);

  List<ConstructionModel> constructions = []; // Déclaration des variables d'état qui gèrent l'affichage

  String? erreur;

  bool isLoading = false;

  Future<void> chargementConstructions() async {
    erreur = null;
    isLoading = true;
    try {
      constructions = await repository.fetchAllConstructions();
    } catch (e) {
      erreur = e.toString();
      isLoading = false;
    } finally {
      isLoading = false;
    }
  }
}