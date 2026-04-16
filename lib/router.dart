import 'package:go_router/go_router.dart';

import 'screens/home_page.dart';
import 'screens/task_detail_page.dart';
import 'models/task.dart';

import 'Customer/Intro/Screens/intro_screen.dart';
import 'auth/screens/lets_you_in.dart';

class AppPaths {
  static const maps = '/maps';
  static const task = '/task';
  static const intro = '/intro';
  static const letsYouIn = '/lets-you-in';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppPaths.maps, // ✅ start app from intro
  routes: [
    GoRoute(
      path: AppPaths.maps,
      builder: (context, state) => const MyHomePage(title: 'Maps'),
    ),

    GoRoute(
      path: AppPaths.task,
      builder: (context, state) {
        final task = state.extra as Task;
        return TaskDetailPage(
          task: task,
          onChanged: () {},
          onDelete: () {},
        );
      },
    ),

    GoRoute(
      path: AppPaths.intro,
      builder: (context, state) => const IntroScreen(),
    ),

    GoRoute(
      path: AppPaths.letsYouIn,
      builder: (context, state) => const LetsYouInScreen(),
    ),
  ],
);
