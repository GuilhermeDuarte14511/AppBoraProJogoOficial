import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({required this.index, super.key});

  final int index;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: index,
      onTap: (value) {
        final paths = ['/home', '/games', '/groups', '/ranking', '/profile'];
        context.go(paths[value]);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'INÍCIO'),
        BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: 'JOGOS'),
        BottomNavigationBarItem(icon: Icon(Icons.groups_outlined), label: 'GRUPOS'),
        BottomNavigationBarItem(icon: Icon(Icons.leaderboard_outlined), label: 'RANKING'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'PERFIL'),
      ],
    );
  }
}
