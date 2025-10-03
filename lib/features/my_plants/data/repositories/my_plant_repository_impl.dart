// lib/features/my_plants/data/repositories/my_plant_repository_impl.dart
import '../../domain/entities/my_plant_entity.dart';
import '../../domain/repositories/my_plant_repository.dart';
import '../datasources/my_plant_remote_datasource.dart';

class MyPlantRepositoryImpl implements MyPlantRepository {
  final MyPlantRemoteDataSource remoteDataSource;
  MyPlantRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<MyPlant>> getMyPlants() async {
    return await remoteDataSource.fetchMyPlants();
  }

  @override
  Future<void> addMyPlant(String plantId, String? nickname) async {
    return await remoteDataSource.postMyPlant(plantId, nickname);
  }

  @override
  Future<void> deleteMyPlant(String myPlantId) async {
    return await remoteDataSource.removeMyPlant(myPlantId);
  }
}