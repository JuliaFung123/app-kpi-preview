import 'package:app_remake/screens/kpi/kpi_forms_menu_screen.dart';
import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/kpi/kpi_shared_widgets.dart';
import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

class KpiTaskStageScreen extends StatefulWidget {
  const KpiTaskStageScreen({
    super.key,
    this.cycleName = 'Cycle Name',
    this.stageName = 'Stage Name',
    this.stageType = 'Stage Type',
    this.flow = KpiStageFlow.objectiveSetting,
  });

  final String cycleName;
  final String stageName;
  final String stageType;
  final KpiStageFlow flow;

  static const _primary = Color(0xFF0F46C1);
  static const _secondary = Color(0xFF389BE3);
  static const _headerBg = Color(0xFFFAFAFA);
  static const _background = Color(0xFFF5F5F5);
  static const _onSurface = Color(0xDE000000);
  static const _onSurfaceVariant = Color(0x8A000000);
  static const _error = Color(0xFFFF5252);
  static const _avatarUrl =
      'https://www.figma.com/api/mcp/asset/afc85bf3-1487-46aa-ad78-7af345c6caa2';

  static const _description =
      'Description. richtext. Construction projects are often complex, '
      'involving many people, processes, and tools to ensure successful '
      'completion on time and within budget. Believe it or not, many '
      'construction projects fail due to poor planning, leading to overruns. '
      'Therefore, our first goal will be to improve project efficiency.';

  static const _guideline =
      'Stage Instruction Guideline. rich text. Construction projects are '
      'often complex, involving many people, processes, and tools to ensure '
      'successful completion on time and within budget. Believe it or not, '
      'many construction projects fail due to poor planning, leading to '
      'overruns. Therefore, our first goal will be to improve project efficiency.';

  static const _approvalSteps = [
    _ApprovalStep(
      title: '未來審批步驟名稱',
      description: 'Description (如有）',
    ),
    _ApprovalStep(
      title: '未來審批步驟名稱',
      description: 'Description (如有）',
    ),
    _ApprovalStep(
      title: '未來審批步驟名稱',
      description: 'Description (如有）',
    ),
  ];

  static void open(
    BuildContext context, {
    required String title,
    required String stageType,
    KpiStageFlow flow = KpiStageFlow.objectiveSetting,
  }) {
    Navigator.of(context).push(
      KpiSlideRoute(
        page: KpiTaskStageScreen(
          stageName: title,
          stageType: stageType,
          flow: flow,
        ),
      ),
    );
  }

  @override
  State<KpiTaskStageScreen> createState() => _KpiTaskStageScreenState();
}

class _KpiTaskStageScreenState extends State<KpiTaskStageScreen> {
  bool _showAllApprovalSteps = false;

  @override
  Widget build(BuildContext context) {
    final steps = _showAllApprovalSteps
        ? KpiTaskStageScreen._approvalSteps
        : KpiTaskStageScreen._approvalSteps.take(2).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: KpiPrimaryAppBar(
        title: widget.cycleName,
        onBack: () => Navigator.maybePop(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ColoredBox(
              color: Colors.white,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                children: [
                  Text(
                    widget.stageName,
                    style: AppTypography.titleSmall.copyWith(
                      fontWeight: FontWeight.w500,
                      color: KpiTaskStageScreen._onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _StageTypeChip(label: widget.stageType),
                  const SizedBox(height: 16),
                  Text(
                    KpiTaskStageScreen._description,
                    style: AppTypography.bodyMedium.copyWith(
                      color: KpiTaskStageScreen._onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Divider(
                    height: 1,
                    color: Color(0x1F000000),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Instruction Guideline',
                    style: AppTypography.titleSmall.copyWith(
                      fontWeight: FontWeight.w500,
                      color: KpiTaskStageScreen._onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    KpiTaskStageScreen._guideline,
                    style: AppTypography.bodyMedium.copyWith(
                      color: KpiTaskStageScreen._onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const _InfoSummaryCard(
                    avatarUrl: KpiTaskStageScreen._avatarUrl,
                  ),
                  const SizedBox(height: 16),
                  _ApprovalCard(
                    steps: steps,
                    showAll: _showAllApprovalSteps,
                    onToggleShowAll: () {
                      setState(() => _showAllApprovalSteps = !_showAllApprovalSteps);
                    },
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: KpiTaskStageScreen._background,
            padding: const EdgeInsets.all(24),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: KpiTaskStageScreen._secondary,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shadowColor: Colors.black26,
                    shape: const StadiumBorder(),
                    textStyle: AppTypography.titleMedium.copyWith(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                      height: 1,
                    ),
                  ),
                  onPressed: () {
                    // Both Stage Info pages use Fill in Forms, but each continues
                    // into its own forms menu (obj_set vs Performance Review).
                    KpiFormsMenuScreen.open(
                      context,
                      stageName: widget.stageName,
                      flow: widget.flow,
                    );
                  },
                  child: const Text('Fill in Forms'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StageTypeChip extends StatelessWidget {
  const _StageTypeChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: KpiTaskStageScreen._primary),
      ),
      child: Text(
        label,
        style: AppTypography.bodySmall.copyWith(
          color: KpiTaskStageScreen._primary,
        ),
      ),
    );
  }
}

class _InfoSummaryCard extends StatelessWidget {
  const _InfoSummaryCard({required this.avatarUrl});

  final String avatarUrl;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: KpiTaskStageScreen._headerBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _InfoRow(
              label: 'Application Num',
              value: Text(
                'Text',
                style: AppTypography.bodyLarge.copyWith(
                  color: KpiTaskStageScreen._onSurface,
                ),
              ),
            ),
            _PersonRow(label: 'Appraisee', avatarUrl: avatarUrl),
            _PersonRow(label: 'Appraiser', avatarUrl: avatarUrl),
            _InfoRow(
              label: 'Date',
              showDivider: false,
              value: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '2024/06/30 - 2024/06/30',
                    style: AppTypography.bodyLarge.copyWith(
                      color: KpiTaskStageScreen._onSurface,
                    ),
                  ),
                  Text(
                    '3 days left',
                    style: AppTypography.bodySmall.copyWith(
                      color: KpiTaskStageScreen._error,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.showDivider = true,
  });

  final String label;
  final Widget value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 64,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  label,
                  style: AppTypography.bodySmall.copyWith(
                    color: KpiTaskStageScreen._onSurfaceVariant,
                  ),
                ),
              ),
              const Spacer(),
              value,
            ],
          ),
        ),
        if (showDivider)
          const Divider(height: 1, color: Color(0x1F000000)),
      ],
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.label,
    required this.avatarUrl,
  });

  final String label;
  final String avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 64,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  label,
                  style: AppTypography.bodySmall.copyWith(
                    color: KpiTaskStageScreen._onSurfaceVariant,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipOval(
                      child: Image.network(
                        avatarUrl,
                        width: 28,
                        height: 28,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => CircleAvatar(
                          radius: 14,
                          backgroundColor: const Color(0xFF4CAF50),
                          child: Icon(
                            Icons.sentiment_satisfied_alt,
                            size: 18,
                            color: Colors.yellow.shade700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Name',
                              style: AppTypography.bodyLarge.copyWith(
                                color: KpiTaskStageScreen._onSurface,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '12346',
                              style: AppTypography.bodyMedium.copyWith(
                                color: KpiTaskStageScreen._onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Job title',
                          style: AppTypography.bodySmall.copyWith(
                            color: KpiTaskStageScreen._onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: Color(0x1F000000)),
      ],
    );
  }
}

class _ApprovalCard extends StatelessWidget {
  const _ApprovalCard({
    required this.steps,
    required this.showAll,
    required this.onToggleShowAll,
  });

  final List<_ApprovalStep> steps;
  final bool showAll;
  final VoidCallback onToggleShowAll;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: KpiTaskStageScreen._headerBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '审批流程',
              style: AppTypography.titleSmall.copyWith(
                fontWeight: FontWeight.w700,
                height: 18 / 14,
                color: KpiTaskStageScreen._onSurface,
              ),
            ),
            const SizedBox(height: 24),
            for (var i = 0; i < steps.length; i++)
              _ApprovalStepRow(
                step: steps[i],
                isLast: i == steps.length - 1,
              ),
            Center(
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFF5F5F5),
                  foregroundColor: KpiTaskStageScreen._onSurface,
                  minimumSize: const Size(0, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: onToggleShowAll,
                child: Text(
                  showAll ? 'Show Less' : 'Show All',
                  style: AppTypography.titleSmall.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ApprovalStepRow extends StatelessWidget {
  const _ApprovalStepRow({
    required this.step,
    required this.isLast,
  });

  final _ApprovalStep step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                const SizedBox(height: 4),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.26),
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: Colors.black.withValues(alpha: 0.12),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: AppTypography.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 20 / 14,
                      color: KpiTaskStageScreen._onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    step.description,
                    style: AppTypography.bodySmall.copyWith(
                      height: 16 / 12,
                      color: KpiTaskStageScreen._onSurfaceVariant,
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
}

class _ApprovalStep {
  const _ApprovalStep({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;
}
