// lib/features/plants_catalog/presentation/providers/plant_provider.dart
import 'package:flutter/foundation.dart';
import '../../domain/entities/plant_entity.dart';
import '../../domain/usecases/get_plants.dart';

class PlantProvider with ChangeNotifier {
  final GetPlants getPlantsUseCase;
  PlantProvider({required this.getPlantsUseCase});

  List<Plant> _plants = [];
  bool _isLoading = false;
  String? _error;

  List<Plant> get plants => _plants;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchPlants() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _plants = await getPlantsUseCase();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}