// lib/features/my_plants/domain/repositories/my_plant_repository.dart
import '../entities/my_plant_entity.dart';

abstract class MyPlantRepository {
  Future<List<MyPlant>> getMyPlants();
  Future<void> addMyPlant(String plantId, String? nickname);
  Future<void> deleteMyPlant(String myPlantId);
}