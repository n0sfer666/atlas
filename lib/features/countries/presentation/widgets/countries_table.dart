import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/format/formatters.dart';
import '../../domain/country.dart';
import 'flag_thumb.dart';

class CountriesTable extends StatelessWidget {
  const CountriesTable({required this.countries, super.key});

  final List<Country> countries;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: MediaQuery.sizeOf(context).width - 96,
        ),
        child: DataTable(
          showCheckboxColumn: false,
          columnSpacing: 28,
          columns: const [
            DataColumn(label: Text('Country')),
            DataColumn(label: Text('Region')),
            DataColumn(label: Text('Capital')),
            DataColumn(label: Text('Population'), numeric: true),
            DataColumn(label: Text('Area'), numeric: true),
            DataColumn(label: Text('Density'), numeric: true),
          ],
          rows: [
            for (final country in countries)
              DataRow(
                onSelectChanged: (_) =>
                    context.push('/country/${country.code}'),
                cells: [
                  DataCell(
                    Row(
                      children: [
                        FlagThumb(url: country.flagUrl, width: 28),
                        const SizedBox(width: 10),
                        Text(country.name),
                      ],
                    ),
                  ),
                  DataCell(Text(country.region)),
                  DataCell(Text(country.capital ?? '—')),
                  DataCell(Text(Formatters.integer(country.population))),
                  DataCell(Text(Formatters.areaKm2(country.area))),
                  DataCell(
                    Text(Formatters.density(country.population, country.area)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
