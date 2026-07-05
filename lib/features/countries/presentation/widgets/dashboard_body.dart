import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../application/countries_providers.dart';
import 'countries_table.dart';
import 'country_list_tile.dart';
import 'filters_bar.dart';
import 'region_bar_chart.dart';
import 'summary_cards.dart';

class DashboardBody extends ConsumerWidget {
  const DashboardBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(summaryProvider);
    final stats = ref.watch(regionStatsProvider);
    final countries = ref.watch(filteredCountriesProvider);
    final theme = Theme.of(context);
    final compact = context.isCompact;
    final horizontal = compact ? 16.0 : 32.0;
    final gap = EdgeInsets.fromLTRB(horizontal, 8, horizontal, 8);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(horizontal, 16, horizontal, 8),
          sliver: SliverToBoxAdapter(child: SummaryCards(summary: summary)),
        ),
        SliverPadding(
          padding: gap,
          sliver: SliverToBoxAdapter(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        'Population by region',
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: 12),
                    RegionBarChart(stats: stats),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: gap,
          sliver: const SliverToBoxAdapter(child: FiltersBar()),
        ),
        SliverPadding(
          padding: gap,
          sliver: SliverToBoxAdapter(
            child: Semantics(
              header: true,
              child: Text(
                'Countries (${countries.length})',
                style: theme.textTheme.titleMedium,
              ),
            ),
          ),
        ),
        if (compact)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(horizontal, 4, horizontal, 24),
            sliver: SliverList.builder(
              itemCount: countries.length,
              itemBuilder: (context, index) =>
                  CountryListTile(country: countries[index]),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.fromLTRB(horizontal, 4, horizontal, 24),
            sliver: SliverToBoxAdapter(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: CountriesTable(countries: countries),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
