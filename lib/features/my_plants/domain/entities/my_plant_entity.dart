// lib/features/my_plants/domain/entities/my_plant_entity.dart
import '../../../plants_catalog/domain/entities/plant_entity.dart';

class MyPlant {
  final String id;
  final String nickname;
  final String location;
  final String nextWatering;
  final Plant plantInfo;

  MyPlant({
    required this.id,
    required this.nickname,
    required this.location,
    required this.nextWatering,
    required this.plantInfo,
  });
}