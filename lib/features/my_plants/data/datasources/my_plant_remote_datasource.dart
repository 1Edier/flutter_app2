// lib/features/my_plants/data/datasources/my_plant_remote_datasource.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exception.dart';
import '../../../../core/network/http_client.dart';
import '../../../../core/utils/constants.dart';
import '../models/my_plant_model.dart';

abstract class MyPlantRemoteDataSource {
  Future<List<MyPlantModel>> fetchMyPlants();
  Future<void> postMyPlant(String plantId, String? nickname);
  Future<void> removeMyPlant(String myPlantId);
}

class MyPlantRemoteDataSourceImpl implements MyPlantRemoteDataSource {
  final http.Client client;

  MyPlantRemoteDataSourceImpl({http.Client? client}) : client = client ?? HttpClient().client;

  @override
  Future<List<MyPlantModel>> fetchMyPlants() async {
    final url = Uri.parse('${AppConstants.baseUrl}/my-plants');
    try {
      final response = await client.get(url, headers: {"Content-Type": "application/json"});

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded = json.decode(response.body);
        final List<dynamic> plantsJson = decoded['data'];
        return plantsJson.map((json) => MyPlantModel.fromJson(json)).toList();
      } else {
        throw ServerException("Error al obtener mis plantas: ${response.statusCode}");
      }
    } catch (e) {
      throw NetworkException("Error de conexión al obtener mis plantas: $e");
    }
  }

  @override
  Future<void> postMyPlant(String plantId, String? nickname) async {
    final url = Uri.parse('${AppConstants.baseUrl}/my-plants');
    try {
      final response = await client.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          'plantId': plantId,
          if (nickname != null) 'nickname': nickname,
        }),
      );

      if (response.statusCode != 201) {
        throw ServerException("Error al añadir planta: ${response.statusCode}");
      }
    } catch (e) {
      throw NetworkException("Error de conexión al añadir planta: $e");
    }
  }

  @override
  Future<void> removeMyPlant(String myPlantId) async {
    final url = Uri.parse('${AppConstants.baseUrl}/my-plants/$myPlantId');
    try {
      final response = await client.delete(url, headers: {"Content-Type": "application/json"});

      if (response.statusCode == 404) {
        throw NotFoundException("La planta no fue encontrada en tu colección");
      } else if (response.statusCode != 200) {
        throw ServerException("Error al eliminar planta: ${response.statusCode}");
      }
    } catch (e) {
      throw NetworkException("Error de conexión al eliminar planta: $e");
    }
  }
}