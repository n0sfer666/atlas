import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/countries_filter.dart';
import '../../application/countries_providers.dart';

class FiltersBar extends ConsumerWidget {
  const FiltersBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(filterControllerProvider);
    final regions = ref.watch(availableRegionsProvider);
    final controller = ref.read(filterControllerProvider.notifier);

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 260,
          child: TextField(
            onChanged: controller.setQuery,
            textInputAction: TextInputAction.search,
            decoration: const InputDecoration(
              labelText: 'Search country or capital',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        SizedBox(
          width: 200,
          child: DropdownButtonFormField<String>(
            initialValue: filter.region,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Region'),
            items: [
              for (final region in regions)
                DropdownMenuItem(value: region, child: Text(region)),
            ],
            onChanged: (value) {
              if (value != null) controller.setRegion(value);
            },
          ),
        ),
        SizedBox(
          width: 190,
          child: DropdownButtonFormField<SortField>(
            initialValue: filter.sortField,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Sort by'),
            items: [
              for (final field in SortField.values)
                DropdownMenuItem(value: field, child: Text(field.label)),
            ],
            onChanged: (value) {
              if (value != null) controller.setSortField(value);
            },
          ),
        ),
        IconButton.filledTonal(
          onPressed: controller.toggleDirection,
          tooltip: filter.sortDirection == SortDirection.asc
              ? 'Ascending, tap for descending'
              : 'Descending, tap for ascending',
          icon: Icon(
            filter.sortDirection == SortDirection.asc
                ? Icons.arrow_upward
                : Icons.arrow_downward,
          ),
        ),
      ],
    );
  }
}
