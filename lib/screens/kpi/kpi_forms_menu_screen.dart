import 'package:app_remake/screens/kpi/kpi_acknowledging_screen.dart';
import 'package:app_remake/screens/kpi/kpi_form_section_screen.dart';
import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/kpi/kpi_shared_widgets.dart';
import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

/// Figma forms menus:
/// - Objective Setting — blue arrows: `form composition-obj` → `obj form - 1/2/3`
///   → `Acknowledging-1`
/// - Performance Review — red arrows: `form composition pr` → `pr form - 1…7`
/// - Test — Card 3: `form composition test` → `test`
class KpiFormsMenuScreen extends StatefulWidget {
  const KpiFormsMenuScreen({
    super.key,
    this.stageName = 'Stage Name',
    this.flow = KpiStageFlow.objectiveSetting,
  });

  final String stageName;
  final KpiStageFlow flow;

  static void open(
    BuildContext context, {
    required String stageName,
    KpiStageFlow flow = KpiStageFlow.objectiveSetting,
  }) {
    Navigator.of(context).push(
      KpiSlideRoute(
        page: KpiFormsMenuScreen(stageName: stageName, flow: flow),
      ),
    );
  }

  @override
  State<KpiFormsMenuScreen> createState() => _KpiFormsMenuScreenState();
}

class _KpiFormsMenuScreenState extends State<KpiFormsMenuScreen> {
  late final List<_FormGroupData> _groups;

  bool get _isPr => widget.flow == KpiStageFlow.performanceReview;

  @override
  void initState() {
    super.initState();
    _groups = _isPr ? _prGroups() : _objGroups();
  }

  static List<_FormGroupData> _objGroups() => [
    _FormGroupData(
      name: 'Group Name',
      expanded: true,
      weight: '50%',
      editable: true,
      sections: [
        _FormSectionData(
          name: 'Section Name',
          expanded: true,
          weight: '50%',
          editable: true,
          items: const [
            _FormItemData(title: 'Question', weight: '50%', editable: true),
            _FormItemData(
              title: 'Open Question 0%',
              weight: '50%',
              editable: true,
            ),
            _FormItemData(title: 'Question', weight: '50%', editable: true),
          ],
        ),
        _FormSectionData(
          name: 'Competency Title',
          expanded: true,
          weight: '50%',
          editable: true,
          items: const [
            _FormItemData(title: 'Question', weight: '50%', editable: true),
            _FormItemData(title: 'Question', weight: '50%', editable: true),
            _FormItemData(title: 'Question', weight: '50%', editable: true),
          ],
        ),
      ],
    ),
    _FormGroupData(
      name: 'Group Name',
      weight: '50%',
      editable: true,
      sections: [
        _FormSectionData(
          name: 'Section Name',
          weight: '50%',
          editable: true,
          items: const [],
        ),
        _FormSectionData(
          name: 'Competency Title',
          weight: '50%',
          editable: true,
          items: const [],
        ),
      ],
    ),
    _FormGroupData(
      name: 'Group Name',
      weight: '50%',
      editable: true,
      sections: [
        _FormSectionData(
          name: 'Section Name',
          weight: '50%',
          editable: true,
          items: const [],
        ),
        _FormSectionData(
          name: 'Competency Title',
          weight: '50%',
          editable: true,
          items: const [],
        ),
      ],
    ),
  ];

  static List<_FormGroupData> _prGroups() => [
    _FormGroupData(
      name: 'Group Name',
      expanded: true,
      score: '1.1245',
      weight: '50%',
      progress: 0.55,
      sections: [
        _FormSectionData(
          name: 'Section Name',
          expanded: true,
          score: '1.1245',
          weight: '50%',
          progress: 0.55,
          items: const [
            _FormItemData(
              title: 'Question',
              score: '1.1245',
              weight: '50%',
              badgeCount: 2,
              badgeColor: Color(0xFFE91E63),
              completed: true,
            ),
            _FormItemData(
              title: 'Open Question 0%',
              score: '0',
              weight: '0%',
              completed: true,
            ),
            _FormItemData(title: 'Question', score: '-', weight: '50%'),
          ],
        ),
        _FormSectionData(
          name: 'Competency Title',
          expanded: true,
          score: '1.1245',
          weight: '50%',
          completed: true,
          items: const [
            _FormItemData(
              title: 'Question',
              score: '1.1245',
              weight: '50%',
              badgeCount: 2,
              badgeColor: Color(0xFFE91E63),
              completed: true,
            ),
            _FormItemData(
              title: 'Question',
              score: '1.1245',
              weight: '50%',
              badgeCount: 2,
              badgeColor: Color(0xFFE91E63),
              completed: true,
            ),
            _FormItemData(
              title: 'Question',
              score: '1.1245',
              weight: '50%',
              badgeCount: 2,
              badgeColor: Color(0xFF4CAF50),
              completed: true,
            ),
          ],
        ),
      ],
    ),
    _FormGroupData(
      name: 'Group Name',
      score: '1.1245',
      weight: '50%',
      completed: true,
      sections: [
        _FormSectionData(
          name: 'Section Name',
          score: '1.1245',
          weight: '50%',
          completed: true,
          items: const [],
        ),
        _FormSectionData(
          name: 'Competency Title',
          score: '1.1245',
          weight: '50%',
          completed: true,
          items: const [],
        ),
      ],
    ),
    _FormGroupData(
      name: 'Group Name',
      score: '1.1245',
      weight: '50%',
      progress: 0.4,
      sections: [
        _FormSectionData(
          name: 'Section Name',
          score: '1.1245',
          weight: '50%',
          progress: 0.4,
          items: const [],
        ),
        _FormSectionData(
          name: 'Competency Title',
          score: '1.1245',
          weight: '50%',
          completed: true,
          items: const [],
        ),
      ],
    ),
  ];

  bool get _canSubmit => true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: KpiPrimaryAppBar(
        title: widget.stageName,
        onBack: () => Navigator.maybePop(context),
      ),
      body: ColoredBox(
        color: KpiColors.background,
        child: ListView.builder(
          padding: EdgeInsets.fromLTRB(_isPr ? 8 : 12, 8, _isPr ? 8 : 12, 16),
          itemCount: _groups.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _GroupCard(
                group: _groups[index],
                isPerformanceReview: _isPr,
                onToggleGroup: () {
                  setState(() {
                    _groups[index].expanded = !_groups[index].expanded;
                  });
                },
                onToggleSection: (sectionIndex) {
                  setState(() {
                    final section = _groups[index].sections[sectionIndex];
                    section.expanded = !section.expanded;
                  });
                },
                onOpenGroup: () {
                  KpiFormSectionScreen.open(
                    context,
                    groupName: _groups[index].name,
                    flow: widget.flow,
                  );
                },
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: _SubmitFooter(
        canSubmit: _canSubmit,
        onSubmit: () {
          if (widget.flow != KpiStageFlow.objectiveSetting) {
            Navigator.of(context).popUntil((route) {
              return route.settings.name == KpiRouteNames.dashboard ||
                  route.isFirst;
            });
            return;
          }

          // Blue arrows from the obj flow lead to Acknowledging-1.
          KpiAcknowledgingScreen.open(context);
        },
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({
    required this.group,
    required this.isPerformanceReview,
    required this.onToggleGroup,
    required this.onToggleSection,
    required this.onOpenGroup,
  });

  final _FormGroupData group;
  final bool isPerformanceReview;
  final VoidCallback onToggleGroup;
  final ValueChanged<int> onToggleSection;
  final VoidCallback onOpenGroup;

  @override
  Widget build(BuildContext context) {
    if (isPerformanceReview) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x24000000),
              blurRadius: 2.5,
              offset: Offset(0, 1),
            ),
            BoxShadow(
              color: Color(0x24000000),
              blurRadius: 1,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _MenuRow(
                title: group.name,
                titleStyle: AppTypography.titleMedium.copyWith(
                  color: KpiColors.onSurface,
                ),
                expanded: group.expanded,
                onTap: onToggleGroup,
                isPerformanceReview: true,
                score: group.score,
                weight: group.weight,
                progress: group.progress,
                completed: group.completed,
                scoreBadgeStyle: _ScoreBadgeStyle.dark,
              ),
              if (group.expanded)
                for (var i = 0; i < group.sections.length; i++) ...[
                  const SizedBox(height: 8),
                  _SectionBlock(
                    section: group.sections[i],
                    isPerformanceReview: true,
                    onToggle: () => onToggleSection(i),
                  ),
                ],
              const SizedBox(height: 8),
              KpiSquareActionButton(
                color: KpiColors.primary,
                icon: Icons.arrow_forward,
                onTap: onOpenGroup,
              ),
            ],
          ),
        ),
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24000000),
            blurRadius: 2.5,
            offset: Offset(0, 1),
          ),
          BoxShadow(
            color: Color(0x24000000),
            blurRadius: 1,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            _MenuRow(
              title: group.name,
              titleStyle: AppTypography.titleMedium.copyWith(
                color: KpiColors.onSurface,
              ),
              expanded: group.expanded,
              onTap: onToggleGroup,
              isPerformanceReview: isPerformanceReview,
              score: group.score,
              weight: group.weight,
              editable: group.editable,
              progress: group.progress,
              completed: group.completed,
            ),
            if (group.expanded)
              for (var i = 0; i < group.sections.length; i++) ...[
                const Divider(height: 1, color: Color(0x1F000000)),
                _SectionBlock(
                  section: group.sections[i],
                  isPerformanceReview: isPerformanceReview,
                  onToggle: () => onToggleSection(i),
                ),
              ],
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 4, bottom: 4),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x24000000),
                        blurRadius: 5,
                        offset: Offset(0, 1),
                      ),
                      BoxShadow(
                        color: Color(0x24000000),
                        blurRadius: 2.5,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: KpiSquareActionButton(
                    color: KpiColors.primary,
                    icon: Icons.arrow_forward,
                    onTap: onOpenGroup,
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

class _SectionBlock extends StatelessWidget {
  const _SectionBlock({
    required this.section,
    required this.isPerformanceReview,
    required this.onToggle,
  });

  final _FormSectionData section;
  final bool isPerformanceReview;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    if (isPerformanceReview) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: KpiColors.headerBg,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            _MenuRow(
              title: section.name,
              titleStyle: AppTypography.titleMedium.copyWith(
                color: KpiColors.onSurface,
                height: 1.2,
              ),
              expanded: section.expanded,
              onTap: onToggle,
              isPerformanceReview: true,
              score: section.score,
              weight: section.weight,
              progress: section.progress,
              completed: section.completed,
              scoreBadgeStyle: _ScoreBadgeStyle.light,
            ),
            if (section.expanded)
              for (final item in section.items) ...[
                const Divider(height: 1, color: Color(0x1F000000)),
                _MenuRow(
                  title: item.title,
                  titleStyle: AppTypography.bodyLarge.copyWith(
                    color: KpiColors.onSurfaceVariant,
                    height: 24 / 16,
                  ),
                  expanded: false,
                  showChevron: false,
                  onTap: null,
                  isPerformanceReview: true,
                  score: item.score,
                  weight: item.weight,
                  badgeCount: item.badgeCount,
                  badgeColor: item.badgeColor,
                  completed: item.completed,
                  scoreBadgeStyle: _ScoreBadgeStyle.outline,
                ),
              ],
          ],
        ),
      );
    }

    return Column(
      children: [
        _MenuRow(
          title: section.name,
          titleStyle: AppTypography.titleSmall.copyWith(
            fontWeight: FontWeight.w500,
            color: KpiColors.onSurface,
          ),
          expanded: section.expanded,
          onTap: onToggle,
          isPerformanceReview: isPerformanceReview,
          score: section.score,
          weight: section.weight,
          editable: section.editable,
          progress: section.progress,
          completed: section.completed,
        ),
        if (section.expanded)
          for (final item in section.items)
            Padding(
              padding: const EdgeInsets.only(left: 28),
              child: _MenuRow(
                title: item.title,
                titleStyle: AppTypography.bodyLarge.copyWith(
                  color: KpiColors.onSurface,
                ),
                expanded: false,
                showChevron: false,
                onTap: null,
                isPerformanceReview: isPerformanceReview,
                score: item.score,
                weight: item.weight,
                editable: item.editable,
                badgeCount: item.badgeCount,
                badgeColor: item.badgeColor,
                completed: item.completed,
              ),
            ),
      ],
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.title,
    required this.titleStyle,
    required this.expanded,
    required this.isPerformanceReview,
    this.onTap,
    this.showChevron = true,
    this.score,
    this.weight,
    this.editable = false,
    this.progress,
    this.completed = false,
    this.badgeCount,
    this.badgeColor,
    this.scoreBadgeStyle = _ScoreBadgeStyle.dark,
  });

  final String title;
  final TextStyle titleStyle;
  final bool expanded;
  final bool isPerformanceReview;
  final VoidCallback? onTap;
  final bool showChevron;
  final String? score;
  final String? weight;
  final bool editable;
  final double? progress;
  final bool completed;
  final int? badgeCount;
  final Color? badgeColor;
  final _ScoreBadgeStyle scoreBadgeStyle;

  @override
  Widget build(BuildContext context) {
    if (isPerformanceReview) {
      final row = Padding(
        padding: EdgeInsets.only(
          left: showChevron ? 8 : 36,
          right: 8,
          top: 6,
          bottom: 6,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (showChevron) ...[
              Icon(
                expanded
                    ? Icons.keyboard_arrow_down
                    : Icons.keyboard_arrow_right,
                size: 20,
                color: KpiColors.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: titleStyle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (score != null && weight != null) ...[
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        _ScoreWeightBadge(
                          score: score!,
                          weight: weight!,
                          style: scoreBadgeStyle,
                        ),
                        if (badgeCount != null) ...[
                          const SizedBox(width: 8),
                          _CountBadge(count: badgeCount!, color: badgeColor!),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
            if (progress != null)
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 3,
                  color: KpiColors.primary,
                  backgroundColor: const Color(0x1F000000),
                ),
              )
            else if (completed)
              const Icon(
                Icons.check_circle,
                size: 20,
                color: Color(0xFF12B282),
              ),
          ],
        ),
      );

      if (onTap == null) return row;
      return InkWell(onTap: onTap, child: row);
    }

    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          if (showChevron)
            Icon(
              expanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right,
              size: 20,
              color: KpiColors.onSurfaceVariant,
            )
          else
            const SizedBox(width: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: titleStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isPerformanceReview) ...[
            if (progress != null) ...[
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 3,
                  color: KpiColors.secondary,
                  backgroundColor: const Color(0x1F000000),
                ),
              ),
              const SizedBox(width: 8),
            ],
            if (score != null && weight != null)
              _ScoreWeightBadge(score: score!, weight: weight!),
            if (badgeCount != null) ...[
              const SizedBox(width: 8),
              _CountBadge(count: badgeCount!, color: badgeColor!),
            ],
            if (completed) ...[
              const SizedBox(width: 8),
              const Icon(
                Icons.check_circle,
                size: 20,
                color: Color(0xFF4CAF50),
              ),
            ],
          ] else if (weight != null) ...[
            KpiWeightBadge(label: weight!, editable: editable),
          ],
        ],
      ),
    );

    if (onTap == null) return row;
    return InkWell(onTap: onTap, child: row);
  }
}

enum _ScoreBadgeStyle { dark, light, outline }

class _ScoreWeightBadge extends StatelessWidget {
  const _ScoreWeightBadge({
    required this.score,
    required this.weight,
    this.style = _ScoreBadgeStyle.dark,
  });

  final String score;
  final String weight;
  final _ScoreBadgeStyle style;

  @override
  Widget build(BuildContext context) {
    final isDark = style == _ScoreBadgeStyle.dark;
    final isOutline = style == _ScoreBadgeStyle.outline;
    final bg = switch (style) {
      _ScoreBadgeStyle.dark => KpiColors.onSurfaceVariant,
      _ScoreBadgeStyle.light => KpiColors.background,
      _ScoreBadgeStyle.outline => Colors.transparent,
    };
    final fg = isDark ? KpiColors.headerBg : KpiColors.onSurface;
    final border = isOutline
        ? Border.all(color: const Color(0x1F000000))
        : null;

    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: border,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            score,
            style: AppTypography.labelSmall.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              height: 16 / 11,
              color: fg,
            ),
          ),
          Container(
            width: 1,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            color: fg.withValues(alpha: 0.7),
          ),
          Text(
            weight,
            style: AppTypography.labelSmall.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              height: 16 / 11,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.color});

  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Text(
        '$count',
        style: AppTypography.labelSmall.copyWith(
          fontSize: 10,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SubmitFooter extends StatelessWidget {
  const _SubmitFooter({required this.canSubmit, required this.onSubmit});

  final bool canSubmit;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: KpiColors.background,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  'Total Score',
                  style: AppTypography.bodyMedium.copyWith(
                    color: KpiColors.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                Text(
                  '99.9999',
                  style: AppTypography.headlineSmall.copyWith(
                    color: KpiColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            KpiStadiumButton(
              label: 'Submit',
              enabled: canSubmit,
              onPressed: onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}

class _FormGroupData {
  _FormGroupData({
    required this.name,
    required this.sections,
    this.expanded = false,
    this.score,
    this.weight,
    this.editable = false,
    this.progress,
    this.completed = false,
  });

  final String name;
  final List<_FormSectionData> sections;
  bool expanded;
  final String? score;
  final String? weight;
  final bool editable;
  final double? progress;
  final bool completed;
}

class _FormSectionData {
  _FormSectionData({
    required this.name,
    required this.items,
    this.expanded = false,
    this.score,
    this.weight,
    this.editable = false,
    this.progress,
    this.completed = false,
  });

  final String name;
  final List<_FormItemData> items;
  bool expanded;
  final String? score;
  final String? weight;
  final bool editable;
  final double? progress;
  final bool completed;
}

class _FormItemData {
  const _FormItemData({
    required this.title,
    this.score,
    this.weight,
    this.editable = false,
    this.badgeCount,
    this.badgeColor,
    this.completed = false,
  });

  final String title;
  final String? score;
  final String? weight;
  final bool editable;
  final int? badgeCount;
  final Color? badgeColor;
  final bool completed;
}
