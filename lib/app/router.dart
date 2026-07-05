import 'package:go_router/go_router.dart';

import '../features/countries/presentation/country_detail_page.dart';
import '../features/countries/presentation/dashboard_page.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const DashboardPage(),
      routes: [
        GoRoute(
          path: 'country/:code',
          builder: (context, state) =>
              CountryDetailPage(code: state.pathParameters['code']!),
        ),
      ],
    ),
  ],
);
