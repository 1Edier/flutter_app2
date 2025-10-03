// lib/features/my_plants/presentation/widgets/my_plant_list_tile.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/my_plant_entity.dart';
import '../providers/my_plants_provider.dart';

class MyPlantListTile extends StatelessWidget {
  final MyPlant myPlant;

  const MyPlantListTile({Key? key, required this.myPlant}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(myPlant.plantInfo.imageUrl),
        ),
        title: Text(myPlant.nickname, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(myPlant.location),
            Text('Próximo riego: ${myPlant.nextWatering}'),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete_outline, color: Colors.red.shade700),
          onPressed: () => _showDeleteConfirmation(context, myPlant),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, MyPlant myPlant) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Confirmar Eliminación'),
          content: Text('¿Estás seguro de que quieres eliminar a ${myPlant.nickname} de tu colección?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
            TextButton(
              child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
              onPressed: () {
                context.read<MyPlantsProvider>().deletePlantFromMyCollection(myPlant.id);
                Navigator.of(ctx).pop();
              },
            ),
          ],
        );
      },
    );
  }
}