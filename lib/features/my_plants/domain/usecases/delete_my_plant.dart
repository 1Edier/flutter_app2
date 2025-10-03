// lib/features/my_plants/domain/usecases/delete_my_plant.dart
import '../../../my_plants/domain/repositories/my_plant_repository.dart';

class DeleteMyPlant {
  final MyPlantRepository repository;
  DeleteMyPlant(this.repository);

  Future<void> call(String myPlantId) async {
    return await repository.deleteMyPlant(myPlantId);
  }
}