import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/errors/result.dart';
import '../../../first_access/presentation/providers/first_access_controller.dart';
import '../../../first_access/presentation/providers/first_access_state.dart';
import '../../di/home_providers.dart';
import '../../domain/entities/home_dashboard.dart';
import 'home_state.dart';

final homeControllerProvider = NotifierProvider<HomeController, HomeState>(
  HomeController.new,
);

class HomeController extends Notifier<HomeState> {
  @override
  HomeState build() {
    Future.microtask(loadHome);
    return const HomeState(isLoading: true);
  }

  Future<void> loadHome() async {
    final firstAccess = ref.read(firstAccessControllerProvider);
    if (firstAccess.cartinha != null) {
      state = _fromFirstAccessCard(firstAccess);
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref.read(loadHomeDashboardUseCaseProvider).call();

    switch (result) {
      case Success(value: final dashboard):
        state = _fromDashboard(dashboard);
      case Error(failure: final failure):
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
    }
  }

  void confirmarPresenca() {
    final partidaId = state.proximoJogoId;
    if (state.presencaConfirmada || partidaId == null) return;

    state = state.copyWith(
      presencaConfirmada: true,
      confirmados: (state.confirmados + 1)
          .clamp(0, state.limiteJogadores)
          .toInt(),
      clearError: true,
    );
    unawaited(_persistPresence(partidaId: partidaId, confirm: true));
  }

  void cancelarPresenca() {
    final partidaId = state.proximoJogoId;
    if (!state.presencaConfirmada || partidaId == null) return;

    state = state.copyWith(
      presencaConfirmada: false,
      confirmados: (state.confirmados - 1)
          .clamp(0, state.limiteJogadores)
          .toInt(),
      clearError: true,
    );
    unawaited(_persistPresence(partidaId: partidaId, confirm: false));
  }

  void goToGroups() {}
  void goToRanking() {}
  void goToEvolution() {}
  void goToPayments() {}
  void goToProfile() {}
  void goToNotifications() {}
  void goToGames() {}

  Future<void> _persistPresence({
    required String partidaId,
    required bool confirm,
  }) async {
    final result = confirm
        ? await ref.read(confirmHomePresenceUseCaseProvider).call(partidaId)
        : await ref.read(cancelHomePresenceUseCaseProvider).call(partidaId);

    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
    }
  }

  HomeState _fromDashboard(HomeDashboard dashboard) {
    return HomeState(
      usuarioId: dashboard.usuarioId,
      nomeUsuario: dashboard.nomeUsuario,
      fotoUrl: dashboard.fotoUrl,
      overall: dashboard.overall,
      posicao: dashboard.posicao,
      gols: dashboard.gols,
      jogos: dashboard.jogos,
      assistencias: dashboard.assistencias,
      proximoJogoId: dashboard.proximoJogoId,
      proximoJogoTitulo: dashboard.proximoJogoTitulo,
      proximoJogoLocal: dashboard.proximoJogoLocal,
      proximoJogoData: dashboard.proximoJogoData,
      confirmados: dashboard.confirmados,
      limiteJogadores: dashboard.limiteJogadores,
      presencaConfirmada: dashboard.presencaConfirmada,
      financeiroEmDia: dashboard.financeiroEmDia,
      rankingPosicao: dashboard.rankingPosicao,
      evolucaoOverallMes: dashboard.evolucaoOverallMes,
      hasNotification: dashboard.hasNotification,
    );
  }

  HomeState _fromFirstAccessCard(FirstAccessState firstAccess) {
    final cartinha = firstAccess.cartinha!;
    return HomeState(
      usuarioId: cartinha.usuarioId,
      nomeUsuario: cartinha.nomeExibicao,
      fotoUrl: cartinha.fotoUrl,
      overall: cartinha.overall.value,
      posicao: cartinha.posicao.abbreviation,
      gols: cartinha.gols,
      jogos: cartinha.jogos,
      assistencias: cartinha.assistencias,
      proximoJogoTitulo: '',
      proximoJogoLocal: '',
      proximoJogoData: '',
      confirmados: 0,
      limiteJogadores: 0,
      presencaConfirmada: false,
      financeiroEmDia: true,
      rankingPosicao: 0,
      evolucaoOverallMes: 0,
      hasNotification: false,
    );
  }
}
