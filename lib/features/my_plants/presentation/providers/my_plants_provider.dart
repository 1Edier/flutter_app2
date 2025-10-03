// lib/features/my_plants/presentation/providers/my_plants_provider.dart
import 'package:flutter/foundation.dart';
import '../../domain/entities/my_plant_entity.dart';
import '../../domain/usecases/add_my_plant.dart';
import '../../domain/usecases/delete_my_plant.dart';
import '../../domain/usecases/get_my_plants.dart';

class MyPlantsProvider with ChangeNotifier {
  final GetMyPlants getMyPlantsUseCase;
  final AddMyPlant addMyPlantUseCase;
  final DeleteMyPlant deleteMyPlantUseCase;

  MyPlantsProvider({
    required this.getMyPlantsUseCase,
    required this.addMyPlantUseCase,
    required this.deleteMyPlantUseCase,
  });

  List<MyPlant> _myPlants = [];
  bool _isLoading = false;
  String? _error;

  List<MyPlant> get myPlants => _myPlants;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchMyPlants() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _myPlants = await getMyPlantsUseCase();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addPlantToMyCollection(String plantId) async {
    _error = null; // Limpia errores anteriores
    try {
      await addMyPlantUseCase(plantId);
      await fetchMyPlants(); // Refresca la lista
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deletePlantFromMyCollection(String myPlantId) async {
    try {
      await deleteMyPlantUseCase(myPlantId);
      _myPlants.removeWhere((plant) => plant.id == myPlantId); // Optimistic UI
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      // Si falla, podrías volver a cargar la lista para revertir el cambio
      await fetchMyPlants();
    }
  }
}