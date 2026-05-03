import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/mock_data_providers.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../widgets/ranking_list_item.dart';
import '../widgets/ranking_podium.dart';

class RankingPage extends ConsumerWidget {
  const RankingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ranking = ref.watch(groupRankingProvider);

    return AppScaffold(
      title: 'Ranking',
      bottomNavigationBar: const AppBottomNav(index: 3),
      child: ranking.when(
        loading: () => const AppLoading(),
        error: (error, stackTrace) => Text('Não foi possível carregar o ranking. Tente novamente.'),
        data: (entries) => ListView.separated(
          itemCount: entries.length + 1,
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            if (index == 0) return RankingPodium(entries: entries.take(3).toList());
            final entry = entries[index - 1];
            return RankingListItem(position: entry.posicao, name: entry.apelido, points: entry.pontos);
          },
        ),
      ),
    );
  }
}
