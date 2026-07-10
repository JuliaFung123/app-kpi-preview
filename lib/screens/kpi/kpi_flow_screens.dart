import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/kpi/kpi_shared_widgets.dart';
import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

class KpiListScreen extends StatelessWidget {
  const KpiListScreen({
    super.key,
    required this.title,
    required this.items,
    required this.itemBuilder,
  });

  final String title;
  final List<String> items;
  final Widget Function(BuildContext context, String item, int index)
  itemBuilder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: KpiLightAppBar(
        title: title,
        backgroundColor: const Color(0xFFF5F5F5),
        onBack: () => Navigator.maybePop(context),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) => itemBuilder(context, items[index], index),
      ),
    );
  }
}

class KpiDetailScreen extends StatelessWidget {
  const KpiDetailScreen({
    super.key,
    required this.title,
    required this.subtitle,
    this.chips = const [],
    this.fields = const [],
  });

  final String title;
  final String subtitle;
  final List<String> chips;
  final List<MapEntry<String, String>> fields;

  @override
  Widget build(BuildContext context) {
    final onSurface = Colors.black.withValues(alpha: 0.87);
    final onSurfaceVariant = Colors.black.withValues(alpha: 0.54);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: KpiLightAppBar(
        title: 'Detail',
        backgroundColor: const Color(0xFFF5F5F5),
        onBack: () => Navigator.maybePop(context),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.titleMedium.copyWith(color: onSurface),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: AppTypography.bodyMedium.copyWith(
                      color: onSurfaceVariant,
                    ),
                  ),
                  if (chips.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final chip in chips)
                          Chip(
                            label: Text(
                              chip,
                              style: AppTypography.labelSmall,
                            ),
                          ),
                      ],
                    ),
                  ],
                  if (fields.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    for (final field in fields) ...[
                      Text(
                        field.key,
                        style: AppTypography.labelMedium.copyWith(
                          color: onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        field.value,
                        style: AppTypography.bodyLarge.copyWith(
                          color: onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ],
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.maybePop(context),
                      child: const Text('Back to Dashboard'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void open(
    BuildContext context, {
    required String title,
    required String subtitle,
    List<String> chips = const [],
    List<MapEntry<String, String>> fields = const [],
  }) {
    Navigator.of(context).push(
      KpiFadeScaleRoute(
        page: KpiDetailScreen(
          title: title,
          subtitle: subtitle,
          chips: chips,
          fields: fields,
        ),
      ),
    );
  }
}

class KpiStageDetailScreen extends StatelessWidget {
  const KpiStageDetailScreen({
    super.key,
    required this.stageName,
    required this.stageType,
    required this.dateRange,
    required this.accentColor,
  });

  final String stageName;
  final String stageType;
  final String dateRange;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return KpiDetailScreen(
      title: stageName,
      subtitle: 'Cycle stage overview',
      chips: [stageType],
      fields: [
        MapEntry('Date range', dateRange),
        MapEntry('Status', 'In progress'),
        MapEntry('Owner', 'You'),
      ],
    );
  }

  static void open(
    BuildContext context, {
    required String stageName,
    required String stageType,
    required String dateRange,
    required Color accentColor,
  }) {
    Navigator.of(context).push(
      KpiFadeScaleRoute(
        page: KpiStageDetailScreen(
          stageName: stageName,
          stageType: stageType,
          dateRange: dateRange,
          accentColor: accentColor,
        ),
      ),
    );
  }
}
