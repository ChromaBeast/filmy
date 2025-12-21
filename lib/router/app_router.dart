import 'package:go_router/go_router.dart';
import 'package:film_list/presentation/screens/home_screen.dart';
import 'package:film_list/presentation/screens/movie_detail_screen.dart';

/// App router configuration using go_router
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/movie/:id',
      name: 'movieDetail',
      builder: (context, state) {
        final movieId = int.parse(state.pathParameters['id']!);
        return MovieDetailScreen(movieId: movieId);
      },
    ),
  ],
);
