import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/format/formatters.dart';
import '../../domain/country.dart';
import 'flag_thumb.dart';

class CountryListTile extends StatelessWidget {
  const CountryListTile({required this.country, super.key});

  final Country country;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: FlagThumb(url: country.flagUrl),
        title: Text(country.name),
        subtitle: Text(
          '${country.region} · ${Formatters.compact(country.population)} people',
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/country/${country.code}'),
      ),
    );
  }
}
