import 'package:atlas/app/theme.dart';
import 'package:atlas/features/countries/application/countries_providers.dart';
import 'package:atlas/features/countries/presentation/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/sample_countries.dart';

Future<void> _pumpDashboard(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1440, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        countriesRepositoryProvider.overrideWithValue(
          FakeCountriesRepository(sampleCountries),
        ),
      ],
      child: MaterialApp(theme: AppTheme.light(), home: const DashboardPage()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('renders countries once data loads', (tester) async {
    await _pumpDashboard(tester);

    expect(find.text('Countries (5)'), findsOneWidget);
    expect(find.text('China'), findsWidgets);
    expect(find.text('Germany'), findsWidgets);
  });

  testWidgets('search query narrows the country list', (tester) async {
    await _pumpDashboard(tester);

    await tester.enterText(find.byType(TextField), 'germany');
    await tester.pumpAndSettle();

    expect(find.text('Countries (1)'), findsOneWidget);
    expect(find.text('Germany'), findsWidgets);
    expect(find.text('India'), findsNothing);
  });

  testWidgets('exposes accessible summary semantics', (tester) async {
    final handle = tester.ensureSemantics();
    await _pumpDashboard(tester);

    expect(
      find.bySemanticsLabel(RegExp('Total population')),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(RegExp('Population by region bar chart')),
      findsOneWidget,
    );

    handle.dispose();
  });
}
