// lib/features/plants_catalog/data/repositories/plant_repository_impl.dart
import '../../domain/entities/plant_entity.dart';
import '../../domain/repositories/plant_repository.dart';
import '../datasources/plant_remote_datasource.dart';

class PlantRepositoryImpl implements PlantRepository {
  final PlantRemoteDataSource remoteDataSource;

  PlantRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Plant>> getPlants() async {
    return await remoteDataSource.fetchPlants();
  }
}