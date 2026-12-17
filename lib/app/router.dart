import 'package:go_router/go_router.dart';
import '../features/todos/presentation/screens/home_screen.dart';
import '../features/todos/presentation/screens/todo_details_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'todos/:id',
          name: 'todo-details',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return TodoDetailsScreen(todoId: id);
          },
        ),
      ],
    ),
  ],
);
