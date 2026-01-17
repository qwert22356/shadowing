import 'package:flutter/material.dart';
import 'package:shadowing_trainer/controllers/player_controller.dart';
import 'package:shadowing_trainer/data/database.dart';
import 'package:shadowing_trainer/screens/app_shell.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppDatabase _database;
  late final PlayerController _playerController;

  @override
  void initState() {
    super.initState();
    _database = AppDatabase();
    _playerController = PlayerController(_database);
  }

  @override
  void dispose() {
    _playerController.dispose();
    _database.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shadowing Trainer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: AppShell(
        database: _database,
        playerController: _playerController,
      ),
    );
  }
}

