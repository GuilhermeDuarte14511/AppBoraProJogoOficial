import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../modules/auth/presentation/pages/complete_profile_page.dart';
import '../../modules/auth/presentation/pages/forgot_password_page.dart';
import '../../modules/auth/presentation/pages/login_page.dart';
import '../../modules/auth/presentation/pages/register_page.dart';
import '../../modules/auth/presentation/pages/setup_skills_page.dart';
import '../../modules/auth/di/auth_providers.dart';
import '../../modules/auth/presentation/providers/auth_state_provider.dart';
import '../../modules/auth/presentation/pages/verification_code_page.dart';
import '../../modules/caixa/presentation/pages/cash_page.dart';
import '../../modules/cartinhas/presentation/pages/my_cards_page.dart';
import '../../modules/grupos/presentation/pages/groups_pages.dart';
import '../../modules/grupos/presentation/pages/organizer_dashboard_page.dart';
import '../../modules/home/presentation/pages/home_page.dart';
import '../../modules/first_access/presentation/pages/player_card_reveal_page.dart'
    as first_access;
import '../../modules/first_access/presentation/pages/profile_review_page.dart'
    as first_access;
import '../../modules/first_access/presentation/pages/setup_skills_page.dart'
    as first_access;
import '../../modules/first_access/presentation/pages/sports_profile_basic_page.dart'
    as first_access;
import '../../modules/first_access/presentation/pages/sports_profile_level_page.dart'
    as first_access;
import '../../modules/first_access/presentation/pages/welcome_first_access_page.dart'
    as first_access;
import '../../modules/first_access/presentation/providers/first_access_controller.dart';
import '../../modules/notificacoes/presentation/pages/notifications_page.dart';
import '../../modules/onboarding/presentation/pages/onboarding_page.dart'
    as onboarding;
import '../../modules/pagamentos/presentation/pages/payments_pages.dart';
import '../../modules/partidas/presentation/pages/games_pages.dart';
import '../../modules/partidas/presentation/pages/game_history_page.dart';
import '../../modules/partidas/presentation/pages/search_games_page.dart';
import '../../modules/ranking/presentation/pages/ranking_page.dart';
import '../../modules/solicitacoes/presentation/pages/requests_page.dart';
import '../../modules/splash/presentation/pages/splash_page.dart' as splash;
import '../../modules/usuarios/presentation/pages/profile_pages.dart';
import 'app_redirect_resolver.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final session = ref.read(appSessionProvider);
      final currentUser = ref.read(getCurrentUserUseCaseProvider).call();
      final firstAccess = ref.read(firstAccessControllerProvider);
      return resolveAppRedirect(
        location: state.uri.path,
        isAuthenticated: session.isAuthenticated || currentUser != null,
        firstAccessStatus: firstAccess.status,
      );
    },
    routes: [
      _route('/splash', 'splash', const splash.SplashPage()),
      _route('/onboarding', 'onboarding', const onboarding.OnboardingPage()),
      _route('/login', 'login', const LoginPage()),
      _route('/register', 'register', const RegisterPage()),
      _route('/forgot-password', 'forgot-password', const ForgotPasswordPage()),
      _route('/verify-code', 'verify-code', const VerificationCodePage()),
      _route(
        '/complete-profile',
        'complete-profile',
        const CompleteProfilePage(),
      ),
      _route('/setup-skills', 'setup-skills', const SetupSkillsPage()),
      _route(
        '/first-access/welcome',
        'first-access-welcome',
        const first_access.WelcomeFirstAccessPage(),
      ),
      _route(
        '/first-access/basic-profile',
        'first-access-basic-profile',
        const first_access.SportsProfileBasicPage(),
      ),
      _route(
        '/first-access/level',
        'first-access-level',
        const first_access.SportsProfileLevelPage(),
      ),
      _route(
        '/first-access/skills',
        'first-access-skills',
        const first_access.SetupSkillsPage(),
      ),
      _route(
        '/first-access/review',
        'first-access-review',
        const first_access.ProfileReviewPage(),
      ),
      _route(
        '/first-access/card-reveal',
        'first-access-card-reveal',
        const first_access.PlayerCardRevealPage(),
      ),
      _route('/home', 'home', const HomePage()),
      _route('/games', 'games', const GamesPage()),
      _route('/games/search', 'games-search', const SearchGamesPage()),
      _route('/games/history', 'games-history', const GameHistoryPage()),
      _route('/games/create', 'games-create', const CreateGamePage()),
      _route('/games/:gameId', 'game-detail', const GameDetailPage()),
      _route(
        '/games/:gameId/presence',
        'game-presence',
        const PresenceListPage(),
      ),
      _route(
        '/games/:gameId/team-draw',
        'game-team-draw',
        const TeamDrawPage(),
      ),
      _route('/games/:gameId/close', 'game-close', const CloseGamePage()),
      _route('/games/:gameId/stats', 'game-stats', const GameStatsPage()),
      _route('/games/:gameId/review', 'game-review', const GameReviewPage()),
      _route(
        '/games/:gameId/finished',
        'game-finished',
        const GameFinishedPage(),
      ),
      _route('/groups', 'groups', const GroupsPage()),
      _route('/groups/create', 'groups-create', const CreateGroupPage()),
      _route('/groups/:groupId', 'group-detail', const GroupDetailPage()),
      _route(
        '/groups/:groupId/dashboard',
        'group-dashboard',
        const OrganizerDashboardPage(),
      ),
      _route('/groups/:groupId/edit', 'group-edit', const EditGroupPage()),
      _route(
        '/groups/:groupId/players',
        'group-players',
        const GroupPlayersPage(),
      ),
      _route(
        '/groups/:groupId/payments',
        'group-payments',
        const PaymentsPage(),
      ),
      _route('/groups/:groupId/cash', 'group-cash', const CashPage()),
      _route('/groups/:groupId/ranking', 'group-ranking', const RankingPage()),
      _route('/groups/:groupId/cards', 'group-cards', const MyCardsPage()),
      _route(
        '/groups/:groupId/settings',
        'group-settings',
        const SettingsPage(),
      ),
      _route('/ranking', 'ranking', const RankingPage()),
      _route('/profile', 'profile', const PlayerProfilePage()),
      _route('/notifications', 'notifications', const NotificationsPage()),
      _route('/requests', 'requests', const RequestsPage()),
      _route('/invite', 'invite', const InvitePlayersPage()),
      _route('/join', 'join', const JoinGroupPage()),
      _route('/player/:playerId', 'player', const PlayerProfilePage()),
      _route('/player/:playerId/card', 'player-card', const PlayerCardPage()),
      _route(
        '/player/:playerId/evolution',
        'player-evolution',
        const PlayerEvolutionPage(),
      ),
      _route(
        '/player/:playerId/edit-skills',
        'player-edit-skills',
        const EditSkillsPage(),
      ),
      _route('/profile/edit', 'profile-edit', const EditProfilePage()),
      _route(
        '/groups/:groupId/payments/monthly',
        'monthly-payments',
        const MonthlyPaymentsPage(),
      ),
      _route(
        '/games/:gameId/review/stats',
        'review-stats',
        const SimpleGamePage(title: 'Revisar estatísticas'),
      ),
    ],
  );
});

GoRoute _route(String path, String name, Widget page) {
  return GoRoute(path: path, name: name, builder: (context, state) => page);
}
