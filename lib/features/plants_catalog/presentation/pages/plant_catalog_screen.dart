// lib/features/plants_catalog/presentation/pages/plant_catalog_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/plant_provider.dart';
import '../widgets/plant_card.dart';

class PlantCatalogScreen extends StatelessWidget {
  const PlantCatalogScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PlantProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('🌿 Catálogo de Plantas'),
      ),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, PlantProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ocurrió un error: ${provider.error}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<PlantProvider>().fetchPlants(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }
    if (provider.plants.isEmpty) {
      return const Center(child: Text('No hay plantas en el catálogo.'));
    }

    return RefreshIndicator(
      onRefresh: () => context.read<PlantProvider>().fetchPlants(),
      child: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: provider.plants.length,
        itemBuilder: (context, index) {
          final plant = provider.plants[index];
          return PlantCard(plant: plant);
        },
      ),
    );
  }
}