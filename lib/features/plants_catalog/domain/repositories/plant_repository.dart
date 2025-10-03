// lib/features/plants_catalog/domain/repositories/plant_repository.dart
import '../entities/plant_entity.dart';

abstract class PlantRepository {
  Future<List<Plant>> getPlants();
}