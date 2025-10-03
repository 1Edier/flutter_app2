// lib/app.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/my_plants/domain/usecases/add_my_plant.dart';
import 'features/my_plants/domain/usecases/delete_my_plant.dart';
import 'features/my_plants/domain/usecases/get_my_plants.dart';
import 'features/my_plants/presentation/pages/my_plants_screen.dart';
import 'features/my_plants/presentation/providers/my_plants_provider.dart';
import 'features/plants_catalog/domain/usecases/get_plants.dart';
import 'features/plants_catalog/presentation/pages/plant_catalog_screen.dart';
import 'features/plants_catalog/presentation/providers/plant_provider.dart';

class MyApp extends StatelessWidget {
  final GetPlants getPlantsUseCase;
  final GetMyPlants getMyPlantsUseCase;
  final AddMyPlant addMyPlantUseCase;
  final DeleteMyPlant deleteMyPlantUseCase;

  const MyApp({
    Key? key,
    required this.getPlantsUseCase,
    required this.getMyPlantsUseCase,
    required this.addMyPlantUseCase,
    required this.deleteMyPlantUseCase,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PlantProvider(getPlantsUseCase: getPlantsUseCase)..fetchPlants(),
        ),
        ChangeNotifierProvider(
          create: (_) => MyPlantsProvider(
            getMyPlantsUseCase: getMyPlantsUseCase,
            addMyPlantUseCase: addMyPlantUseCase,
            deleteMyPlantUseCase: deleteMyPlantUseCase,
          )..fetchMyPlants(),
        ),
      ],
      child: MaterialApp(
        title: 'PlantHub',
        theme: ThemeData(
          primarySwatch: Colors.green,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const MainScreen(),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    PlantCatalogScreen(),
    MyPlantsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.eco_outlined),
            activeIcon: Icon(Icons.eco),
            label: 'Catálogo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Mis Plantas',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}