import 'package:go_router/go_router.dart';

import 'pages/course_detail_page.dart';
import 'pages/home_tabs.dart';
import 'pages/sign_up_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) {
        final rawName = state.extra;
        final studentName = rawName is String && rawName.trim().isNotEmpty
            ? rawName.trim()
            : 'Student';
        return HomeTabs(studentName: studentName);
      },
      routes: [
        GoRoute(
          path: 'courses/:id',
          builder: (context, state) {
            final courseId = state.pathParameters['id'] ?? '';
            return CourseDetailPage(courseId: courseId);
          },
        ),
      ],
    ),
  ],
);