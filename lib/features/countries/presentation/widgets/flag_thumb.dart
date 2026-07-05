import 'package:flutter/material.dart';

class FlagThumb extends StatelessWidget {
  const FlagThumb({required this.url, this.width = 40, super.key});

  final String url;
  final double width;

  @override
  Widget build(BuildContext context) {
    final height = width * 0.66;
    final placeholder = Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Icon(Icons.flag_outlined, size: 16),
    );
    if (url.isEmpty) return placeholder;
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder,
      ),
    );
  }
}
