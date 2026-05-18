import 'package:flutter/material.dart';

class SearchGamesHeader extends StatelessWidget {
  const SearchGamesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFF192238),
            child: Icon(Icons.person, color: Colors.white),
          ),
          const Text(
            'BORA JOGO',
            style: TextStyle(
              color: Color(0xFFB7FF00),
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}