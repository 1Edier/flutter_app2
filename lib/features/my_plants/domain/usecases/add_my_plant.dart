// lib/features/my_plants/domain/usecases/add_my_plant.dart
import '../../../my_plants/domain/repositories/my_plant_repository.dart';

class AddMyPlant {
  final MyPlantRepository repository;
  AddMyPlant(this.repository);

  Future<void> call(String plantId, {String? nickname}) async {
    return await repository.addMyPlant(plantId, nickname);
  }
}