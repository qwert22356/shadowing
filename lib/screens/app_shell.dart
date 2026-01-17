import 'package:flutter/material.dart';
import 'package:shadowing_trainer/controllers/player_controller.dart';
import 'package:shadowing_trainer/data/database.dart';
import 'package:shadowing_trainer/screens/home_tab.dart';
import 'package:shadowing_trainer/screens/stats_tab.dart';
import 'package:shadowing_trainer/widgets/bottom_player.dart';

class AppShell extends StatefulWidget {
  final AppDatabase database;
  final PlayerController playerController;

  const AppShell({
    super.key,
    required this.database,
    required this.playerController,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 主内容区域
          IndexedStack(
            index: _currentIndex,
            children: [
              HomeTab(
                database: widget.database,
                playerController: widget.playerController,
              ),
              StatsTab(
                playerController: widget.playerController,
              ),
            ],
          ),
          
          // 全局 Bottom Player
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BottomPlayer(
                  controller: widget.playerController,
                ),
                // Bottom Navigation Bar
                BottomNavigationBar(
                  currentIndex: _currentIndex,
                  onTap: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.bar_chart),
                      label: 'Stats',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

