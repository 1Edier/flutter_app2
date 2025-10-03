// lib/features/my_plants/domain/usecases/get_my_plants.dart
import '../../../my_plants/domain/entities/my_plant_entity.dart';
import '../../../my_plants/domain/repositories/my_plant_repository.dart';

class GetMyPlants {
  final MyPlantRepository repository;
  GetMyPlants(this.repository);

  Future<List<MyPlant>> call() async {
    return await repository.getMyPlants();
  }
}