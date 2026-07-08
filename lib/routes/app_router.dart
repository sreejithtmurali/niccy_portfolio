import 'package:go_router/go_router.dart';
import '../views/home_view.dart';

/// Single-page portfolio: everything lives under `/` and internal
/// navigation is handled by scrolling to sections, not by routing.
final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeView(),
    ),
  ],
);
