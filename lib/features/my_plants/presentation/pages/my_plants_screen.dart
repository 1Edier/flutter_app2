// lib/features/my_plants/presentation/pages/my_plants_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/my_plants_provider.dart';
import '../widgets/my_plant_list_tile.dart';

class MyPlantsScreen extends StatelessWidget {
  const MyPlantsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyPlantsProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('🏡 Mis Plantas'),
      ),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, MyPlantsProvider provider) {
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
              onPressed: () => context.read<MyPlantsProvider>().fetchMyPlants(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }
    if (provider.myPlants.isEmpty) {
      return const Center(
        child: Text('Aún no tienes plantas.\n¡Ve al catálogo para añadir una!', textAlign: TextAlign.center),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<MyPlantsProvider>().fetchMyPlants(),
      child: ListView.builder(
        itemCount: provider.myPlants.length,
        itemBuilder: (context, index) {
          final myPlant = provider.myPlants[index];
          return MyPlantListTile(myPlant: myPlant);
        },
      ),
    );
  }
}