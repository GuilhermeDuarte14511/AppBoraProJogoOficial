import "package:go_router/go_router.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../modules/auth/presentation/pages/complete_profile_page.dart";
import "../../modules/auth/presentation/pages/forgot_password_page.dart";
import "../../modules/auth/presentation/pages/login_page.dart";
import "../../modules/auth/presentation/pages/register_page.dart";
import "../../modules/auth/presentation/pages/setup_skills_page.dart" as auth;
import "../../modules/auth/presentation/pages/verification_code_page.dart";
import "../../modules/buscar_partidas/presentation/pages/procurar_jogos_page.dart";
import "../../modules/buscar_partidas/presentation/pages/resultados_partidas_page.dart";
import "../../modules/buscar_partidas/presentation/pages/mapa_partidas_page.dart";
import "../../modules/caixa/presentation/pages/cash_page.dart";
import "../../modules/cartinhas/presentation/pages/my_cards_page.dart";
import "../../modules/first_access/presentation/pages/player_card_reveal_page.dart";
import "../../modules/first_access/presentation/pages/profile_review_page.dart";
import "../../modules/first_access/presentation/pages/setup_skills_page.dart" as first_access;
import "../../modules/first_access/presentation/pages/sports_profile_basic_page.dart";
import "../../modules/first_access/presentation/pages/sports_profile_level_page.dart";
import "../../modules/first_access/presentation/pages/welcome_first_access_page.dart";
import "../../modules/grupos/presentation/pages/groups_pages.dart";
import "../../modules/grupos/presentation/pages/organizer_dashboard_page.dart";
import "../../modules/home/presentation/pages/home_page.dart";
import "../../modules/notificacoes/presentation/pages/notifications_page.dart";
import "../../modules/onboarding/presentation/pages/onboarding_page.dart";
import "../../modules/pagamentos/presentation/pages/payments_pages.dart";
import "../../modules/partidas/presentation/pages/game_history_page.dart";
import "../../modules/partidas/presentation/pages/games_pages.dart";
import "../../modules/partidas/presentation/pages/search_games_page.dart";
import "../../modules/ranking/presentation/pages/ranking_page.dart";
import "../../modules/solicitacoes/presentation/pages/requests_page.dart";
import "../../modules/splash/presentation/pages/splash_page.dart";
import "../../modules/usuarios/presentation/pages/profile_pages.dart";

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: "/home",
    routes: [
      GoRoute(
        path: "/splash",
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: "/onboarding",
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: "/login",
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: "/register",
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: "/forgot-password",
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: "/verification-code",
        builder: (context, state) => const VerificationCodePage(),
      ),
      GoRoute(
        path: "/complete-profile",
        builder: (context, state) => const CompleteProfilePage(),
      ),
      GoRoute(
        path: "/setup-skills",
        builder: (context, state) => const auth.SetupSkillsPage(),
      ),
      GoRoute(
        path: "/first-access/welcome",
        builder: (context, state) => const WelcomeFirstAccessPage(),
      ),
      GoRoute(
        path: "/first-access/basic-profile",
        builder: (context, state) => const SportsProfileBasicPage(),
      ),
      GoRoute(
        path: "/first-access/level",
        builder: (context, state) => const SportsProfileLevelPage(),
      ),
      GoRoute(
        path: "/first-access/skills",
        builder: (context, state) => const first_access.SetupSkillsPage(),
      ),
      GoRoute(
        path: "/first-access/review",
        builder: (context, state) => const ProfileReviewPage(),
      ),
      GoRoute(
        path: "/first-access/card-reveal",
        builder: (context, state) => const PlayerCardRevealPage(),
      ),
      GoRoute(
        path: "/home",
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: "/buscar",
        builder: (context, state) => const ProcurarJogosPage(),
      ),
      GoRoute(
        path: "/buscar/resultados",
        builder: (context, state) => const ResultadosPartidasPage(),
      ),
      GoRoute(
        path: "/buscar/mapa",
        builder: (context, state) => const MapaPartidasPage(),
      ),
      GoRoute(
        path: "/games",
        builder: (context, state) => const GamesPage(),
      ),
      GoRoute(
        path: "/games/create",
        builder: (context, state) => const CreateGamePage(),
      ),
      GoRoute(
        path: "/games/history",
        builder: (context, state) => const GameHistoryPage(),
      ),
      GoRoute(
        path: "/games/search",
        builder: (context, state) => const SearchGamesPage(),
      ),
      GoRoute(
        path: "/games/:gameId",
        builder: (context, state) => const GameDetailPage(),
      ),
      GoRoute(
        path: "/games/:gameId/presence",
        builder: (context, state) => const PresenceListPage(),
      ),
      GoRoute(
        path: "/games/:gameId/team-draw",
        builder: (context, state) => const TeamDrawPage(),
      ),
      GoRoute(
        path: "/games/:gameId/close",
        builder: (context, state) => const CloseGamePage(),
      ),
      GoRoute(
        path: "/games/:gameId/stats",
        builder: (context, state) => const GameStatsPage(),
      ),
      GoRoute(
        path: "/games/:gameId/review",
        builder: (context, state) => const GameReviewPage(),
      ),
      GoRoute(
        path: "/games/:gameId/finished",
        builder: (context, state) => const GameFinishedPage(),
      ),
      GoRoute(
        path: "/groups",
        builder: (context, state) => const GroupsPage(),
      ),
      GoRoute(
        path: "/groups/create",
        builder: (context, state) => const CreateGroupPage(),
      ),
      GoRoute(
        path: "/groups/:groupId",
        builder: (context, state) => const GroupDetailPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/edit",
        builder: (context, state) => const EditGroupPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/players",
        builder: (context, state) => const GroupPlayersPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/dashboard",
        builder: (context, state) => const OrganizerDashboardPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/payments",
        builder: (context, state) => const PaymentsPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/cash",
        builder: (context, state) => const CashPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/ranking",
        builder: (context, state) => const RankingPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/cards",
        builder: (context, state) => const MyCardsPage(),
      ),
      GoRoute(
        path: "/groups/:groupId/settings",
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: "/ranking",
        builder: (context, state) => const RankingPage(),
      ),
      GoRoute(
        path: "/profile",
        builder: (context, state) => const PlayerProfilePage(),
      ),
      GoRoute(
        path: "/profile/edit",
        builder: (context, state) => const EditProfilePage(),
      ),
      GoRoute(
        path: "/profile/skills",
        builder: (context, state) => const EditSkillsPage(),
      ),
      GoRoute(
        path: "/player/:playerId/card",
        builder: (context, state) => const PlayerCardPage(),
      ),
      GoRoute(
        path: "/player/:playerId/evolution",
        builder: (context, state) => const PlayerEvolutionPage(),
      ),
      GoRoute(
        path: "/invite",
        builder: (context, state) => const InvitePlayersPage(),
      ),
      GoRoute(
        path: "/join",
        builder: (context, state) => const JoinGroupPage(),
      ),
      GoRoute(
        path: "/requests",
        builder: (context, state) => const RequestsPage(),
      ),
      GoRoute(
        path: "/notifications",
        builder: (context, state) => const NotificationsPage(),
      ),
    ],
  );
});
