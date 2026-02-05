import 'package:app_mvvm_construction/repository/construction_repository.dart';
import 'package:app_mvvm_construction/models/construction_models.dart';

class FirestoreConstructionRepository implements ConstructionRepository {
  @override
  Future<ConstructionModel> deleteConstruction(int id) {
    // TODO: implement deleteConstruction
    throw UnimplementedError();
  }

  @override
  Future<List<ConstructionModel>> fetchAllConstructions() {
    // TODO: implement fetchAllConstructions
    // Récupération des données depuis firestore
    throw UnimplementedError();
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