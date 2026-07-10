import 'package:flutter/material.dart';

class ThemeColorScreen extends StatelessWidget {
  const ThemeColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Theme Color')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _ColorSection(
            title: 'Core colors',
            colors: [
              _ThemeColor(
                'Primary',
                colorScheme.primary,
                colorScheme.onPrimary,
              ),
              _ThemeColor(
                'Primary Container',
                colorScheme.primaryContainer,
                colorScheme.onPrimaryContainer,
              ),
              _ThemeColor(
                'Secondary',
                colorScheme.secondary,
                colorScheme.onSecondary,
              ),
              _ThemeColor(
                'Tertiary',
                colorScheme.tertiary,
                colorScheme.onTertiary,
              ),
              _ThemeColor('Error', colorScheme.error, colorScheme.onError),
            ],
          ),
          const SizedBox(height: 24),
          _ColorSection(
            title: 'Surface colors',
            colors: [
              _ThemeColor(
                'Surface',
                colorScheme.surface,
                colorScheme.onSurface,
              ),
              _ThemeColor(
                'Container Low',
                colorScheme.surfaceContainerLow,
                colorScheme.onSurface,
              ),
              _ThemeColor(
                'Container',
                colorScheme.surfaceContainer,
                colorScheme.onSurface,
              ),
              _ThemeColor(
                'Container High',
                colorScheme.surfaceContainerHigh,
                colorScheme.onSurface,
              ),
              _ThemeColor('Outline', colorScheme.outline, colorScheme.surface),
            ],
          ),
        ],
      ),
    );
  }
}

class _ColorSection extends StatelessWidget {
  const _ColorSection({required this.title, required this.colors});

  final String title;
  final List<_ThemeColor> colors;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [for (final color in colors) _ColorTile(color: color)],
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorTile extends StatelessWidget {
  const _ColorTile({required this.color});

  final _ThemeColor color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 96,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            color.name,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: color.foreground,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            _hex(color.background),
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: color.foreground),
          ),
        ],
      ),
    );
  }

  String _hex(Color color) {
    final value = color.toARGB32() & 0xFFFFFF;
    return '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }
}

class _ThemeColor {
  const _ThemeColor(this.name, this.background, this.foreground);

  final String name;
  final Color background;
  final Color foreground;
}
