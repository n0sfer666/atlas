import 'package:flutter/material.dart';

import '../../../../core/format/formatters.dart';
import '../../domain/dashboard_summary.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({required this.summary, super.key});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final items = <_Metric>[
      _Metric(
        icon: Icons.public,
        label: 'Countries',
        value: Formatters.integer(summary.countryCount),
        semantic: '${summary.countryCount} countries in view',
      ),
      _Metric(
        icon: Icons.groups,
        label: 'Population',
        value: Formatters.compact(summary.totalPopulation),
        semantic:
            'Total population ${Formatters.integer(summary.totalPopulation)}',
      ),
      _Metric(
        icon: Icons.map,
        label: 'Regions',
        value: Formatters.integer(summary.regionCount),
        semantic: '${summary.regionCount} regions',
      ),
      _Metric(
        icon: Icons.emoji_events,
        label: 'Most populous',
        value: summary.largest?.name ?? '—',
        semantic: summary.largest == null
            ? 'No data'
            : 'Most populous country ${summary.largest!.name}',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 4
            : constraints.maxWidth >= 560
                ? 2
                : 1;
        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: columns == 1 ? 4 : 1.9,
          children: [for (final metric in items) _MetricCard(metric: metric)],
        );
      },
    );
  }
}

class _Metric {
  const _Metric({
    required this.icon,
    required this.label,
    required this.value,
    required this.semantic,
  });

  final IconData icon;
  final String label;
  final String value;
  final String semantic;
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.metric});

  final _Metric metric;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: metric.semantic,
      container: true,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                foregroundColor: theme.colorScheme.onPrimaryContainer,
                child: Icon(metric.icon),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      metric.label,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      metric.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
