// lib/features/plants_catalog/presentation/pages/plant_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../my_plants/presentation/providers/my_plants_provider.dart';
import '../../domain/entities/plant_entity.dart';

class PlantDetailScreen extends StatelessWidget {
  final Plant plant;

  const PlantDetailScreen({Key? key, required this.plant}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                plant.name,
                style: const TextStyle(shadows: [Shadow(blurRadius: 10)]),
              ),
              background: Hero(
                tag: 'plant_image_${plant.id}',
                child: Image.network(
                  plant.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.eco),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add_circle_outline),
                      label: const Text('Añadir a Mis Plantas'),
                      onPressed: () async {
                        final provider = context.read<MyPlantsProvider>();
                        await provider.addPlantToMyCollection(plant.id);

                        if (context.mounted) {
                          if (provider.error == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${plant.name} añadida a tu colección.'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error: ${provider.error}'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(plant.scientificName, style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.grey)),
                  const SizedBox(height: 8),
                  Text(plant.description, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  _buildInfoRow(context, Icons.thermostat, 'Dificultad', plant.difficulty),
                  _buildInfoRow(context, Icons.water_drop_outlined, 'Riego', 'Cada ${plant.waterFrequency} días'),
                  _buildInfoRow(context, Icons.wb_sunny_outlined, 'Luz', plant.sunlight),
                  const SizedBox(height: 24),
                  Text('Consejos de Cuidado', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  ...plant.tips.map((tip) => ListTile(
                    leading: const Icon(Icons.check_circle_outline, color: Colors.green),
                    title: Text(tip),
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.green.shade800),
          const SizedBox(width: 16),
          Text('$label:', style: Theme.of(context).textTheme.titleMedium),
          const Spacer(),
          Text(value, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}