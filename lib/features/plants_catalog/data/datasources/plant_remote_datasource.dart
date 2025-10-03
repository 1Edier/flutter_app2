// lib/features/plants_catalog/data/datasources/plant_remote_datasource.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exception.dart';
import '../../../../core/network/http_client.dart';
import '../../../../core/utils/constants.dart';
import '../models/plant_model.dart';

abstract class PlantRemoteDataSource {
  Future<List<PlantModel>> fetchPlants();
}

class PlantRemoteDataSourceImpl implements PlantRemoteDataSource {
  final http.Client client;

  PlantRemoteDataSourceImpl({http.Client? client}) : client = client ?? HttpClient().client;

  @override
  Future<List<PlantModel>> fetchPlants() async {
    final url = Uri.parse('${AppConstants.baseUrl}/plants');
    try {
      final response = await client.get(
        url,
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded = json.decode(response.body);
        final List<dynamic> plantsJson = decoded['data'];
        return plantsJson.map((json) => PlantModel.fromJson(json)).toList();
      } else {
        throw ServerException("Error al obtener plantas: ${response.statusCode}");
      }
    } catch (e) {
      throw NetworkException("Error de conexión al obtener plantas: $e");
    }
  }
}