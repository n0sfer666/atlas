import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme_controller.dart';
import '../application/countries_providers.dart';
import 'widgets/async_value_view.dart';
import 'widgets/dashboard_body.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncCountries = ref.watch(countriesControllerProvider);
    final themeMode = ref.watch(themeControllerProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Atlas — World Data Dashboard'),
        actions: [
          IconButton(
            onPressed: ref.read(themeControllerProvider.notifier).toggle,
            tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
          IconButton(
            onPressed: ref.read(countriesControllerProvider.notifier).refresh,
            tooltip: 'Reload data',
            icon: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: AsyncValueView(
        value: asyncCountries,
        onRetry: ref.read(countriesControllerProvider.notifier).refresh,
        builder: (_) => const DashboardBody(),
      ),
    );
  }
}
