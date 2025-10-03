// lib/features/plants_catalog/data/models/plant_model.dart
import '../../domain/entities/plant_entity.dart';

class PlantModel extends Plant {
  PlantModel({
    required String id,
    required String name,
    required String scientificName,
    required String category,
    required String difficulty,
    required int waterFrequency,
    required String sunlight,
    required String imageUrl,
    required String description,
    required List<String> tips,
  }) : super(
    id: id,
    name: name,
    scientificName: scientificName,
    category: category,
    difficulty: difficulty,
    waterFrequency: waterFrequency,
    sunlight: sunlight,
    imageUrl: imageUrl,
    description: description,
    tips: tips,
  );

  factory PlantModel.fromJson(Map<String, dynamic> json) {
    return PlantModel(
      id: json['id'],
      name: json['name'],
      scientificName: json['scientificName'],
      category: json['category'],
      difficulty: json['difficulty'],
      waterFrequency: json['waterFrequency'],
      sunlight: json['sunlight'],
      imageUrl: json['imageUrl'],
      description: json['description'],
      tips: List<String>.from(json['tips']),
    );
  }
}