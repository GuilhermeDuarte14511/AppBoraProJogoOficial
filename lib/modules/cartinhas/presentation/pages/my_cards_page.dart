import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/mock_data_providers.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../widgets/player_collectible_card.dart';

class MyCardsPage extends ConsumerWidget {
  const MyCardsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final players = ref.watch(mockPlayersProvider);
    return AppScaffold(
      title: 'Suas cartinhas',
      showBack: true,
      child: ListView.separated(
        itemCount: players.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) => PlayerCollectibleCard(player: players[index], compact: true),
      ),
    );
  }
}
