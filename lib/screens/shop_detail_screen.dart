import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

class ShopDetailScreen extends StatelessWidget {
  const ShopDetailScreen({super.key});

  static const _shopImageUrl =
      'https://www.figma.com/api/mcp/asset/0aa48c81-5b3b-4ee7-b1be-8545cb1f429b';
  static const _activityImageUrl =
      'https://www.figma.com/api/mcp/asset/587ad899-cc8d-49a6-878a-64031ad88ff6';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          '店舖Name',
          style: AppTypography.titleLarge.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: const [
          _ShopInfoCard(),
          SizedBox(height: 12),
          _ActivitySection(),
          SizedBox(height: 12),
          _ShopDataSection(),
        ],
      ),
    );
  }
}

class _ShopInfoCard extends StatelessWidget {
  const _ShopInfoCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: theme.colorScheme.surface,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'We provide well designed HRMS widely used by organization in Hong Kong, Taiwan, Macau and China.\n'
                  'Security, Stability and Calculation Accuracy are our major focus.',
                  style: AppTypography.bodyMedium.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  ShopDetailScreen._shopImageUrl,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const _InfoDivider(),
          const SizedBox(height: 8),
          const _InfoRow(icon: Icons.label, label: 'Type', value: '咖啡店'),
          const SizedBox(height: 8),
          const _InfoDivider(),
          const SizedBox(height: 8),
          _OpeningHoursRow(theme: theme),
          const SizedBox(height: 8),
          const _InfoDivider(),
          const SizedBox(height: 8),
          const _InfoRow(
            icon: Icons.public,
            label: 'Website',
            value: 'https://www.mrchr.com',
            isLink: true,
          ),
          const SizedBox(height: 8),
          const _InfoDivider(),
          const SizedBox(height: 8),
          const _InfoRow(
            icon: Icons.phone,
            label: 'Phone',
            value: '2456 7890',
            isLink: true,
          ),
          const SizedBox(height: 8),
          const _InfoDivider(),
          const SizedBox(height: 8),
          const _InfoRow(
            icon: Icons.location_on,
            label: 'Address',
            value:
                'Units 2803-2807, 28/F, CEO Tower,\nNo. 77 Wing Hong Street, Cheung Sha Wan,\nKowloon, Hong Kong',
          ),
        ],
      ),
    );
  }
}

class _OpeningHoursRow extends StatefulWidget {
  const _OpeningHoursRow({required this.theme});

  final ThemeData theme;

  @override
  State<_OpeningHoursRow> createState() => _OpeningHoursRowState();
}

class _OpeningHoursRowState extends State<_OpeningHoursRow> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final hoursText = _isExpanded
        ? '星期一 10:00-12:00, 13:00-18:00\n'
              '星期二 10:00-12:00, 13:00-18:00,\n'
              '20:00-22:00\n'
              '星期三 10:00-12:00, 13:00-18:00\n'
              '星期四 10:00-12:00, 13:00-18:00\n'
              '星期五 10:00-12:00\n'
              '星期六 休息'
        : '星期二 10:00-12:00, 13:00-18:00,\n20:00-22:00';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: Color(0xFF189E69),
                ),
                const SizedBox(width: 4),
                Text(
                  '營業中',
                  style: AppTypography.titleSmall.copyWith(
                    color: const Color(0xFF189E69),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              hoursText,
              style: AppTypography.titleSmall.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() => _isExpanded = !_isExpanded);
            },
            icon: Icon(
              _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            ),
            iconSize: 20,
            style: IconButton.styleFrom(
              fixedSize: const Size.square(32),
              minimumSize: const Size.square(32),
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLink = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isLink;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final valueColor = isLink
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface;
    final hasMultipleLines = value.contains('\n');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        crossAxisAlignment: hasMultipleLines
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.bodyMedium.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: AppTypography.titleSmall.copyWith(
                color: valueColor,
                decoration: isLink ? TextDecoration.underline : null,
                decorationColor: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoDivider extends StatelessWidget {
  const _InfoDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      color: Theme.of(context).colorScheme.outlineVariant,
    );
  }
}

class _ActivitySection extends StatelessWidget {
  const _ActivitySection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _SectionTitle('活動/MALL'),
          SizedBox(height: 10),
          _ActivityCard(),
          SizedBox(height: 10),
          _ActivityCard(),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            ShopDetailScreen._activityImageUrl,
            width: double.infinity,
            height: 220,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '聖誕Party將於24日下午1點開始',
                style: AppTypography.titleMedium.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '12月14日 - 12月20日',
                    style: AppTypography.bodyMedium.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'HK\$ 1,234.56',
                    style: AppTypography.titleMedium.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const _MetaSeparator(),
                  Icon(
                    Icons.monetization_on,
                    size: 20,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '50',
                    style: AppTypography.titleMedium.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                  const _MetaSeparator(),
                  Icon(
                    Icons.redeem,
                    size: 20,
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '3',
                    style: AppTypography.titleMedium.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MetaSeparator extends StatelessWidget {
  const _MetaSeparator();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        '/',
        style: AppTypography.titleSmall.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _ShopDataSection extends StatelessWidget {
  const _ShopDataSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _SectionTitle('店資料'),
          SizedBox(height: 12),
          _PlaceholderCard(label: '活動'),
          SizedBox(height: 12),
          _PlaceholderCard(label: 'Product'),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTypography.titleMedium.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

class _PlaceholderCard extends StatelessWidget {
  const _PlaceholderCard({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
        height: 201,
        width: double.infinity,
        child: Center(
          child: Text(
            label,
            style: AppTypography.titleMedium.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
