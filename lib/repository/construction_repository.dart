import 'package:app_mvvm_construction/models/construction_models.dart';

abstract class ConstructionRepository {
  Future<List<ConstructionModel>> fetchAllConstructions();
  Future<ConstructionModel> fetchConstruction(int id);
  Future<ConstructionModel> updateConstruction(ConstructionModel construction);
  Future<ConstructionModel> deleteConstruction(int id);
}