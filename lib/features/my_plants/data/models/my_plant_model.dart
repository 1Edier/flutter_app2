// lib/features/my_plants/data/models/my_plant_model.dart
import '../../../plants_catalog/data/models/plant_model.dart';
import '../../domain/entities/my_plant_entity.dart';

class MyPlantModel extends MyPlant {
  MyPlantModel({
    required String id,
    required String nickname,
    required String location,
    required String nextWatering,
    required PlantModel plantInfo,
  }) : super(
    id: id,
    nickname: nickname,
    location: location,
    nextWatering: nextWatering,
    plantInfo: plantInfo,
  );

  factory MyPlantModel.fromJson(Map<String, dynamic> json) {
    return MyPlantModel(
      id: json['id'],
      nickname: json['nickname'],
      location: json['location'],
      nextWatering: json['nextWatering'],
      plantInfo: PlantModel.fromJson(json['plantInfo']),
    );
  }
}