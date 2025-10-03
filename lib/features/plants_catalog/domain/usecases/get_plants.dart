// lib/features/plants_catalog/domain/usecases/get_plants.dart
import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

class GetPlants {
  final PlantRepository repository;
  GetPlants(this.repository);

  Future<List<Plant>> call() async {
    return await repository.getPlants();
  }
}