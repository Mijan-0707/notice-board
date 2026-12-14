import 'package:go_router/go_router.dart';
import 'package:notice_board/app/routes/app_routes.dart';
import 'package:notice_board/features/notices/presentation/pages/notices_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.notices,
    routes: [
      GoRoute(
        path: AppRoutes.notices,
        builder: (context, state) => const NoticesPage(),
      ),
    ],
  );
}
