import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/format/formatters.dart';
import '../application/countries_providers.dart';
import '../domain/country.dart';

class CountryDetailPage extends ConsumerWidget {
  const CountryDetailPage({required this.code, super.key});

  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(countriesControllerProvider);
    final country = ref.watch(countryByCodeProvider(code));

    return Scaffold(
      appBar: AppBar(title: Text(country?.name ?? 'Country')),
      body: switch ((country, async.isLoading)) {
        (final Country value, _) => _Detail(country: value),
        (null, true) => const Center(child: CircularProgressIndicator()),
        _ => _NotFound(code: code),
      },
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final facts = <(String, String)>[
      ('Region', country.region),
      ('Subregion', country.subregion.isEmpty ? '—' : country.subregion),
      ('Capital', country.capital ?? '—'),
      ('Population', Formatters.integer(country.population)),
      ('Area', Formatters.areaKm2(country.area)),
      ('Density', Formatters.density(country.population, country.area)),
    ];

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 820),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Semantics(
              label: 'Flag of ${country.name}',
              image: true,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 3 / 2,
                  child: country.flagUrl.isEmpty
                      ? const ColoredBox(color: Colors.black12)
                      : Image.network(country.flagUrl, fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(country.officialName, style: theme.textTheme.titleMedium),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [for (final fact in facts) _FactTile(fact: fact)],
            ),
            const SizedBox(height: 24),
            _ChipSection(title: 'Languages', values: country.languages),
            const SizedBox(height: 16),
            _ChipSection(title: 'Currencies', values: country.currencies),
          ],
        ),
      ),
    );
  }
}

class _FactTile extends StatelessWidget {
  const _FactTile({required this.fact});

  final (String, String) fact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: '${fact.$1}: ${fact.$2}',
      container: true,
      child: Container(
        width: 240,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fact.$1,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(fact.$2, style: theme.textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

class _ChipSection extends StatelessWidget {
  const _ChipSection({required this.title, required this.values});

  final String title;
  final List<String> values;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: theme.textTheme.titleSmall),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (values.isEmpty)
              const Text('—')
            else
              for (final value in values) Chip(label: Text(value)),
          ],
        ),
      ],
    );
  }
}

class _NotFound extends StatelessWidget {
  const _NotFound({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('No country found for "$code"'),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => context.go('/'),
            child: const Text('Back to dashboard'),
          ),
        ],
      ),
    );
  }
}
