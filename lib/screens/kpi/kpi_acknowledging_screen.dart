import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/kpi/kpi_shared_widgets.dart';
import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

/// Figma Acknowledging-1 (agree) → Acknowledging-2 (選審批人 sheet).
/// Submit is disabled until "I agree XX" is checked.
/// When approvers are required, Submit opens the 選審批人 bottom sheet.
class KpiAcknowledgingScreen extends StatefulWidget {
  const KpiAcknowledgingScreen({
    super.key,
    this.requireApprovers = true,
  });

  final bool requireApprovers;

  static void open(BuildContext context, {bool requireApprovers = true}) {
    Navigator.of(context).push(
      KpiSlideRoute(
        page: KpiAcknowledgingScreen(requireApprovers: requireApprovers),
        settings: const RouteSettings(name: KpiRouteNames.acknowledging),
      ),
    );
  }

  /// Figma Arrow 4 / green return: after submit, go back to KPI dashboard.
  static void completeAndReturn(BuildContext context) {
    Navigator.of(context).popUntil((route) {
      return route.settings.name == KpiRouteNames.dashboard || route.isFirst;
    });
  }

  @override
  State<KpiAcknowledgingScreen> createState() => _KpiAcknowledgingScreenState();
}

class _KpiAcknowledgingScreenState extends State<KpiAcknowledgingScreen> {
  bool _agreed = false;

  static const _bullets = [
    'Employees are the most valuable assets of an organisation. Harmonious labour relations can be strengthened through employers’ efforts in implementing enlightened human resource management practices, thereby building a stable working environment.',
    'The Employment Ordinance (EO) provides the minimum standards on employment rights and benefits.',
    'Employees are entitled to paid sick leave to guard against loss of earnings due to illness under stipulated conditions. As a matter of fact, many enlightened employers are offering sick leave benefits which are more generous than those provided under the EO in order to enhance staff commitment. The purpose of this guide is to provide some useful guidelines on human resource management practices relating to sick leave1.',
    'Whilst ensuring that employees are given their proper entitlements under the law and their contracts, it is equally important for employers to implement good human resource management practices relating to sick leave. Adopting such practices can help an organisation enhance staff morale and operational efficiency.',
  ];

  Future<void> _onSubmit() async {
    if (!_agreed) return;

    if (widget.requireApprovers) {
      final submitted = await showKpiApproverSheet(context);
      if (submitted != true || !mounted) return;
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Acknowledging submitted — returned to dashboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    KpiAcknowledgingScreen.completeAndReturn(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: KpiPrimaryAppBar(
        title: 'Acknowledging',
        onBack: () => Navigator.maybePop(context),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Acknowledging如有',
            style: AppTypography.titleMedium.copyWith(
              fontSize: 18,
              height: 26 / 18,
              fontWeight: FontWeight.w500,
              color: KpiColors.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          for (final bullet in _bullets) ...[
            _BulletParagraph(text: bullet),
            const SizedBox(height: 16),
          ],
          DecoratedBox(
            decoration: BoxDecoration(
              color: KpiColors.headerBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: InkWell(
                onTap: () => setState(() => _agreed = !_agreed),
                borderRadius: BorderRadius.circular(8),
                child: Row(
                  children: [
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: Checkbox(
                        value: _agreed,
                        onChanged: (value) {
                          setState(() => _agreed = value ?? false);
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'I agree XX',
                      style: AppTypography.bodyLarge.copyWith(
                        color: KpiColors.onSurface,
                        height: 24 / 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ColoredBox(
        color: KpiColors.background,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: FilledButton(
              onPressed: _agreed ? _onSubmit : null,
              style: FilledButton.styleFrom(
                backgroundColor: KpiColors.secondary,
                disabledBackgroundColor: KpiColors.secondary.withValues(
                  alpha: 0.38,
                ),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white70,
                minimumSize: const Size.fromHeight(48),
                elevation: 4,
                shape: const StadiumBorder(),
                textStyle: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                  height: 1,
                ),
              ),
              child: const Text('Submit'),
            ),
          ),
        ),
      ),
    );
  }
}

class _BulletParagraph extends StatelessWidget {
  const _BulletParagraph({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, right: 8),
          child: Container(
            width: 5,
            height: 5,
            decoration: const BoxDecoration(
              color: KpiColors.onSurface,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: AppTypography.bodyLarge.copyWith(
              color: KpiColors.onSurface,
              height: 24 / 16,
              letterSpacing: 0.08,
            ),
          ),
        ),
      ],
    );
  }
}

Future<bool?> showKpiApproverSheet(BuildContext context) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const _ApproverBottomSheet(),
  );
}

class _ApproverBottomSheet extends StatefulWidget {
  const _ApproverBottomSheet();

  @override
  State<_ApproverBottomSheet> createState() => _ApproverBottomSheetState();
}

class _ApproverBottomSheetState extends State<_ApproverBottomSheet> {
  final _approvers = [
    _ApproverChipData('Name'),
    _ApproverChipData('NameName'),
    _ApproverChipData('Name Name Name'),
    _ApproverChipData('Name'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 4),
            Container(
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0x42000000),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            SizedBox(
              height: 64,
              child: Center(
                child: Text(
                  '選審批人',
                  style: AppTypography.titleMedium.copyWith(
                    color: KpiColors.onSurface,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0x42000000)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (var i = 0; i < _approvers.length; i++)
                              _ApproverChip(
                                name: _approvers[i].name,
                                onRemove: () {
                                  setState(() => _approvers.removeAt(i));
                                },
                              ),
                          ],
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.arrow_drop_down,
                          color: KpiColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ColoredBox(
              color: KpiColors.background,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  style: FilledButton.styleFrom(
                    backgroundColor: KpiColors.secondary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                    elevation: 4,
                    shape: const StadiumBorder(),
                    textStyle: AppTypography.titleMedium.copyWith(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                      height: 1,
                    ),
                  ),
                  child: const Text('Submit'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ApproverChipData {
  _ApproverChipData(this.name);

  final String name;
}

class _ApproverChip extends StatelessWidget {
  const _ApproverChip({
    required this.name,
    required this.onRemove,
  });

  final String name;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      padding: const EdgeInsets.only(right: 4),
      decoration: BoxDecoration(
        color: const Color(0x1F000000),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(
            radius: 12,
            backgroundColor: Color(0xFF9E9E9E),
            child: Icon(Icons.person, size: 14, color: Colors.white),
          ),
          const SizedBox(width: 6),
          Text(
            name,
            style: AppTypography.bodySmall.copyWith(
              color: KpiColors.onSurface,
            ),
          ),
          const SizedBox(width: 2),
          InkWell(
            onTap: onRemove,
            customBorder: const CircleBorder(),
            child: const Icon(
              Icons.cancel,
              size: 18,
              color: KpiColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
