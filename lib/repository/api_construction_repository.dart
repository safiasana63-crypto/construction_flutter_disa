import 'dart:convert';

import 'package:app_mvvm_construction/dto/construction_dto.dart';
import 'package:app_mvvm_construction/repository/construction_repository.dart';
import 'package:app_mvvm_construction/models/construction_models.dart';
import 'package:http/http.dart' as http;

class ApiConstructionRepository implements ConstructionRepository {
  // mon API MockAPI créée
  static const String _baseUrl = "https://698472e5885008c00db13adb.mockapi.io/construction";
  
  @override
  Future<ConstructionModel> deleteConstruction(int id) {
    // TODO: implement deleteConstruction
    throw UnimplementedError();
  }

  @override
  Future<List<ConstructionModel>> fetchAllConstructions() async {
    List<ConstructionModel> constructions = [];
    try {
      // Appel à mon API MockAPI
      final response = await http.get(Uri.parse(_baseUrl));
      if (response.statusCode == 200) {
        print(response.body);
        // Traitement avec ConstructionDto, ConstructionModel
        final resultat = jsonDecode(response.body); // 1. Récupération des résultats

        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(
          resultat,
        ); // 2. Convertir en List<Map<String,dynamic>>

        constructions = contenu.map((constructionEnCours) {
          // 3. Convertir en List<ConstructionModel>

          ConstructionDto dto = ConstructionDto.fromJson(
              constructionEnCours); // 3.1. Convertir en DTO

          ConstructionModel construction = ConstructionModel(
            // 3.2. Convertir le DTO en model
            id: dto.id,
            nom: dto.nom,
            chefProjet: dto.chefProjet,
            budget: dto.budget,
            localisation: dto.localisation,
            dateDebut: dto.dateDebut,
            dateFin: dto.dateFin,
            statut: dto.statut,
          );

          return construction; // 3.3 Retourner le model
        }).toList();

        return constructions;
      } else {
        throw Exception("Erreur de chargement des projets de construction");
      }
    } catch (e) {
      print("Erreur de chargement");
      rethrow; // Important !
    }
  }

  @override
  Future<ConstructionModel> fetchConstruction(int id) {
    // TODO: implement fetchConstruction
    throw UnimplementedError();
  }

  @override
  Future<ConstructionModel> updateConstruction(ConstructionModel construction) {
    // TODO: implement updateConstruction
    throw UnimplementedError();
  }
}