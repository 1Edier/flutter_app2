// lib/main.dart
import 'package:flutter/material.dart';
import 'app.dart';
import 'features/my_plants/data/datasources/my_plant_remote_datasource.dart';
import 'features/my_plants/data/repositories/my_plant_repository_impl.dart';
import 'features/my_plants/domain/usecases/add_my_plant.dart';
import 'features/my_plants/domain/usecases/delete_my_plant.dart';
import 'features/my_plants/domain/usecases/get_my_plants.dart';
import 'features/plants_catalog/data/datasources/plant_remote_datasource.dart';
import 'features/plants_catalog/data/repositories/plant_repository_impl.dart';
import 'features/plants_catalog/domain/usecases/get_plants.dart';

void main() {
  // --- INYECCIÓN DE DEPENDENCIAS ---

  // Feature: Plant Catalog
  final plantRemoteDataSource = PlantRemoteDataSourceImpl();
  final plantRepository = PlantRepositoryImpl(remoteDataSource: plantRemoteDataSource);
  final getPlantsUseCase = GetPlants(plantRepository);

  // Feature: My Plants
  final myPlantRemoteDataSource = MyPlantRemoteDataSourceImpl();
  final myPlantRepository = MyPlantRepositoryImpl(remoteDataSource: myPlantRemoteDataSource);
  final getMyPlantsUseCase = GetMyPlants(myPlantRepository);
  final addMyPlantUseCase = AddMyPlant(myPlantRepository);
  final deleteMyPlantUseCase = DeleteMyPlant(myPlantRepository);

  runApp(MyApp(
    getPlantsUseCase: getPlantsUseCase,
    getMyPlantsUseCase: getMyPlantsUseCase,
    addMyPlantUseCase: addMyPlantUseCase,
    deleteMyPlantUseCase: deleteMyPlantUseCase,
  ));
}