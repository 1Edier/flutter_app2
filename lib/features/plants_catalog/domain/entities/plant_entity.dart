// lib/features/plants_catalog/domain/entities/plant_entity.dart
class Plant {
  final String id;
  final String name;
  final String scientificName;
  final String category;
  final String difficulty;
  final int waterFrequency;
  final String sunlight;
  final String imageUrl;
  final String description;
  final List<String> tips;

  Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.category,
    required this.difficulty,
    required this.waterFrequency,
    required this.sunlight,
    required this.imageUrl,
    required this.description,
    required this.tips,
  });
}