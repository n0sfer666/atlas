import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/format/formatters.dart';
import '../../domain/region_stat.dart';

class RegionBarChart extends StatelessWidget {
  const RegionBarChart({required this.stats, super.key});

  final List<RegionStat> stats;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (stats.isEmpty) {
      return const SizedBox(
        height: 240,
        child: Center(child: Text('No data to chart')),
      );
    }

    final maxPopulation = stats.first.population.toDouble();

    return Semantics(
      label: _semanticSummary(),
      child: ExcludeSemantics(
        child: SizedBox(
          height: 260,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: maxPopulation * 1.15,
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (_) => FlLine(
                  color: theme.colorScheme.outlineVariant,
                  strokeWidth: 1,
                ),
              ),
              borderData: FlBorderData(show: false),
              barTouchData: BarTouchData(
                touchTooltipData: BarTouchTooltipData(
                  getTooltipColor: (_) => theme.colorScheme.inverseSurface,
                  getTooltipItem: (group, _, rod, _) {
                    final stat = stats[group.x];
                    return BarTooltipItem(
                      '${stat.region}\n${Formatters.integer(stat.population)}',
                      TextStyle(color: theme.colorScheme.onInverseSurface),
                    );
                  },
                ),
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 44,
                    getTitlesWidget: (value, meta) => Text(
                      Formatters.compact(value),
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 32,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < 0 || index >= stats.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          _short(stats[index].region),
                          style: theme.textTheme.labelSmall,
                        ),
                      );
                    },
                  ),
                ),
              ),
              barGroups: [
                for (var i = 0; i < stats.length; i++)
                  BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: stats[i].population.toDouble(),
                        color: theme.colorScheme.primary,
                        width: 18,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _semanticSummary() {
    final parts = stats
        .map((s) => '${s.region} ${Formatters.compact(s.population)}')
        .join(', ');
    return 'Population by region bar chart. $parts.';
  }

  static String _short(String region) =>
      region.length <= 8 ? region : '${region.substring(0, 7)}…';
}
