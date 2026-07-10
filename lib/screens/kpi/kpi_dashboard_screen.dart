import 'package:app_remake/screens/kpi/kpi_flow_screens.dart';
import 'package:app_remake/screens/kpi/kpi_forms_menu_screen.dart';
import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/kpi/kpi_shared_widgets.dart';
import 'package:app_remake/screens/kpi/kpi_task_stage_screen.dart';
import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class KpiDashboardScreen extends StatefulWidget {
  const KpiDashboardScreen({super.key});

  @override
  State<KpiDashboardScreen> createState() => _KpiDashboardScreenState();
}

class _KpiDashboardScreenState extends State<KpiDashboardScreen>
    with TickerProviderStateMixin {
  static const _background = Color(0xFFF5F5F5);
  static const _onSurface = Color(0xDE000000);
  static const _onSurfaceVariant = Color(0x8A000000);
  static const _onSurfaceMuted = Color(0x73000000);

  late final AnimationController _entranceController;

  final _taskCards = const [
    _KpiTaskCardData(
      title: 'obj_set_stage Name',
      stageType: 'Objective Setting',
      action: 'Take action',
      dateRange: '2021/12/23 - 2021/12/31',
      daysLeft: '3 days left',
      statusLabel: 'Under Review',
      statusAccent: Color(0xFFF5C107),
    ),
    _KpiTaskCardData(
      title: 'Performance Review stage Name',
      stageType: 'Performance Review',
      action: 'Action Type',
      dateRange: '2021/12/23 - 2021/12/31',
      daysLeft: '3 days left',
      statusLabel: 'Chip Text',
      statusAccent: Color(0xFFF5C107),
    ),
    _KpiTaskCardData(
      title: 'test',
      stageType: 'Review',
      action: 'Complete self-assessment',
      dateRange: '2022/01/02 - 2022/01/15',
      daysLeft: '10 days left',
      statusLabel: 'Pending',
      statusAccent: Color(0xFF5E35B1),
    ),
  ];

  final _goalCards = const [
    _KpiGoalCardData(
      title: 'Goals Title',
      description:
          'Descriptions Descriptions Descriptions Descriptions Descriptions',
      completion: '0% completion',
      statusLabel: 'Drafted',
      statusAccent: Color(0xFF8490AD),
    ),
    _KpiGoalCardData(
      title: 'Goals Title',
      description:
          'Descriptions Descriptions Descriptions Descriptions Descriptions',
      completion: '0% completion',
      statusLabel: 'Chip Text',
      statusAccent: Color(0xFF8490AD),
    ),
    _KpiGoalCardData(
      title: 'Increase team productivity',
      description: 'Improve sprint velocity by 15% across Q1 deliverables.',
      completion: '42% completion',
      statusLabel: 'In Progress',
      statusAccent: Color(0xFF00838F),
    ),
  ];

  final _cycleStages = const [
    _KpiCycleStageData(
      name: 'Stage Name',
      type: 'Performance Review',
      dateRange: '2020/12/23 - 2020/12/23',
      accent: Color(0xFF5E35B1),
    ),
    _KpiCycleStageData(
      name: 'Stage 2 Name',
      type: 'Objective Setting',
      dateRange: '2020/12/23 - 2020/12/23',
      accent: Color(0xFF00838F),
    ),
    _KpiCycleStageData(
      name: 'Stage 1 Name',
      type: 'Peer Nomination',
      dateRange: '2020/12/23 - 2020/12/23',
      accent: Color(0xFF827717),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  void _openTaskList() {
    Navigator.of(context).push(
      KpiSlideRoute(
        page: KpiListScreen(
          title: 'Task',
          items: _taskCards.map((card) => card.title).toList(),
          itemBuilder: (context, item, index) {
            final card = _taskCards[index];
            return _KpiTaskCard(
              data: card,
              onTap: () => _openTaskDetail(card, index),
            );
          },
        ),
      ),
    );
  }

  void _openGoalsList() {
    Navigator.of(context).push(
      KpiSlideRoute(
        page: KpiListScreen(
          title: 'My Goals',
          items: _goalCards.map((card) => card.title).toList(),
          itemBuilder: (context, item, index) {
            final card = _goalCards[index];
            return _KpiGoalCard(data: card, onTap: () => _openGoalDetail(card));
          },
        ),
      ),
    );
  }

  void _openTaskDetail(_KpiTaskCardData card, int index) {
    // App Preview enters at Dashboard only. From here:
    // Card 1 → form composition-obj; Card 2 → form composition pr;
    // Card 3 → stage info test.
    if (index == 0) {
      KpiFormsMenuScreen.open(
        context,
        stageName: card.title,
        flow: KpiStageFlow.objectiveSetting,
      );
      return;
    }

    if (index == 1) {
      KpiFormsMenuScreen.open(
        context,
        stageName: card.title,
        flow: KpiStageFlow.performanceReview,
      );
      return;
    }

    if (index == 2) {
      KpiTaskStageScreen.open(
        context,
        title: card.title,
        stageType: card.stageType,
        flow: KpiStageFlow.test,
      );
      return;
    }

    KpiDetailScreen.open(
      context,
      title: card.title,
      subtitle: card.action,
      chips: [card.statusLabel, card.daysLeft],
      fields: [
        MapEntry('Stage type', card.stageType),
        MapEntry('Date range', card.dateRange),
        MapEntry('Action', card.action),
      ],
    );
  }

  void _openGoalDetail(_KpiGoalCardData card) {
    KpiDetailScreen.open(
      context,
      title: card.title,
      subtitle: card.description,
      chips: [card.statusLabel],
      fields: [
        MapEntry('Completion', card.completion),
        MapEntry('Description', card.description),
      ],
    );
  }

  Widget _animatedSection({required int index, required Widget child}) {
    final animation = CurvedAnimation(
      parent: _entranceController,
      curve: Interval(
        0.08 * index,
        0.55 + (0.08 * index),
        curve: Curves.easeOutCubic,
      ),
    );

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: KpiLightAppBar(
        title: 'Dashboard',
        backgroundColor: _background,
        onBack: () => Navigator.maybePop(context),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _animatedSection(
            index: 0,
            child: _KpiSectionHeader(
              title: 'Task',
              count: 6,
              onTap: _openTaskList,
            ),
          ),
          _animatedSection(
            index: 1,
            child: _KpiHorizontalCards(
              itemCount: _taskCards.length,
              itemBuilder: (context, index) => _KpiTaskCard(
                data: _taskCards[index],
                onTap: () => _openTaskDetail(_taskCards[index], index),
              ),
            ),
          ),
          _animatedSection(
            index: 2,
            child: _KpiSectionHeader(
              title: 'My Goals',
              count: 99,
              onTap: _openGoalsList,
            ),
          ),
          _animatedSection(
            index: 3,
            child: _KpiHorizontalCards(
              itemCount: _goalCards.length,
              itemBuilder: (context, index) => _KpiGoalCard(
                data: _goalCards[index],
                onTap: () => _openGoalDetail(_goalCards[index]),
              ),
            ),
          ),
          _animatedSection(
            index: 4,
            child: _KpiCycleSection(
              title: 'Cycle Name XYZ',
              stages: _cycleStages,
            ),
          ),
          _animatedSection(
            index: 5,
            child: _KpiCycleSection(
              title: 'Cycle Name XYZ',
              stages: _cycleStages,
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiSectionHeader extends StatelessWidget {
  const _KpiSectionHeader({
    required this.title,
    required this.count,
    required this.onTap,
  });

  final String title;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
          child: Row(
            children: [
              Text(
                title,
                style: AppTypography.titleMedium.copyWith(
                  color: _KpiDashboardScreenState._onSurface,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFE0E0E0),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$count',
                  style: AppTypography.bodySmall.copyWith(
                    color: _KpiDashboardScreenState._onSurface,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.chevron_right, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _KpiHorizontalCards extends StatelessWidget {
  const _KpiHorizontalCards({
    required this.itemCount,
    required this.itemBuilder,
  });

  final int itemCount;
  final Widget Function(BuildContext context, int index) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 188,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse,
            PointerDeviceKind.trackpad,
            PointerDeviceKind.stylus,
          },
        ),
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: itemCount,
          separatorBuilder: (_, _) => const SizedBox(width: 16),
          itemBuilder: (context, index) {
            return SizedBox(width: 320, child: itemBuilder(context, index));
          },
        ),
      ),
    );
  }
}

class _KpiTaskCardData {
  const _KpiTaskCardData({
    required this.title,
    required this.stageType,
    required this.action,
    required this.dateRange,
    required this.daysLeft,
    required this.statusLabel,
    required this.statusAccent,
  });

  final String title;
  final String stageType;
  final String action;
  final String dateRange;
  final String daysLeft;
  final String statusLabel;
  final Color statusAccent;
}

class _KpiGoalCardData {
  const _KpiGoalCardData({
    required this.title,
    required this.description,
    required this.completion,
    required this.statusLabel,
    required this.statusAccent,
  });

  final String title;
  final String description;
  final String completion;
  final String statusLabel;
  final Color statusAccent;
}

class _KpiCycleStageData {
  const _KpiCycleStageData({
    required this.name,
    required this.type,
    required this.dateRange,
    required this.accent,
  });

  final String name;
  final String type;
  final String dateRange;
  final Color accent;
}

class _KpiTaskCard extends StatefulWidget {
  const _KpiTaskCard({required this.data, required this.onTap});

  final _KpiTaskCardData data;
  final VoidCallback onTap;

  @override
  State<_KpiTaskCard> createState() => _KpiTaskCardState();
}

class _KpiTaskCardState extends State<_KpiTaskCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.98 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: _KpiSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.data.title,
                style: AppTypography.titleSmall.copyWith(
                  fontWeight: FontWeight.w500,
                  color: _KpiDashboardScreenState._onSurface,
                ),
              ),
              const SizedBox(height: 6),
              _KpiMetaRow(
                icon: Icons.label_outline,
                label: widget.data.stageType,
              ),
              const SizedBox(height: 6),
              _KpiMetaRow(
                icon: Icons.fact_check_outlined,
                label: widget.data.action,
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 16,
                    color: _KpiDashboardScreenState._onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      widget.data.dateRange,
                      style: AppTypography.bodySmall.copyWith(
                        color: _KpiDashboardScreenState._onSurfaceVariant,
                      ),
                    ),
                  ),
                  _KpiOutlineChip(
                    label: widget.data.daysLeft,
                    color: const Color(0xFFF0675F),
                  ),
                ],
              ),
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child: _KpiStatusChip(
                  label: widget.data.statusLabel,
                  accent: widget.data.statusAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KpiGoalCard extends StatefulWidget {
  const _KpiGoalCard({required this.data, required this.onTap});

  final _KpiGoalCardData data;
  final VoidCallback onTap;

  @override
  State<_KpiGoalCard> createState() => _KpiGoalCardState();
}

class _KpiGoalCardState extends State<_KpiGoalCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.98 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: _KpiSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.data.title,
                style: AppTypography.titleSmall.copyWith(
                  fontWeight: FontWeight.w500,
                  color: _KpiDashboardScreenState._onSurface,
                ),
              ),
              const SizedBox(height: 6),
              _KpiMetaRow(
                icon: Icons.description_outlined,
                label: widget.data.description,
                maxLines: 2,
              ),
              const SizedBox(height: 6),
              _KpiMetaRow(icon: Icons.percent, label: widget.data.completion),
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child: _KpiStatusChip(
                  label: widget.data.statusLabel,
                  accent: widget.data.statusAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KpiSurfaceCard extends StatelessWidget {
  const _KpiSurfaceCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24000000),
            blurRadius: 9,
            offset: Offset(0, 1),
          ),
          BoxShadow(
            color: Color(0x24000000),
            blurRadius: 5,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: child,
      ),
    );
  }
}

class _KpiMetaRow extends StatelessWidget {
  const _KpiMetaRow({
    required this.icon,
    required this.label,
    this.maxLines = 1,
  });

  final IconData icon;
  final String label;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: _KpiDashboardScreenState._onSurfaceVariant),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodySmall.copyWith(
              color: _KpiDashboardScreenState._onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _KpiOutlineChip extends StatelessWidget {
  const _KpiOutlineChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: AppTypography.labelSmall.copyWith(fontSize: 10, color: color),
      ),
    );
  }
}

class _KpiStatusChip extends StatelessWidget {
  const _KpiStatusChip({required this.label, required this.accent});

  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 20,
            decoration: BoxDecoration(
              color: accent,
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(4),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 6, right: 8),
            child: Text(
              label,
              style: AppTypography.labelSmall.copyWith(
                fontSize: 10,
                color: _KpiDashboardScreenState._onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiCycleSection extends StatelessWidget {
  const _KpiCycleSection({required this.title, required this.stages});

  final String title;
  final List<_KpiCycleStageData> stages;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.black.withValues(alpha: 0.12)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.titleMedium.copyWith(
              color: _KpiDashboardScreenState._onSurface,
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < stages.length; i++)
            _KpiCycleStageRow(data: stages[i], isLast: i == stages.length - 1),
        ],
      ),
    );
  }
}

class _KpiCycleStageRow extends StatelessWidget {
  const _KpiCycleStageRow({required this.data, required this.isLast});

  final _KpiCycleStageData data;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          KpiStageDetailScreen.open(
            context,
            stageName: data.name,
            stageType: data.type,
            dateRange: data.dateRange,
            accentColor: data.accent,
          );
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 17,
                  child: Column(
                    children: [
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
                            margin: const EdgeInsets.symmetric(vertical: 3),
                            color: Colors.black.withValues(alpha: 0.12),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.name,
                        style: AppTypography.titleSmall.copyWith(
                          fontWeight: FontWeight.w500,
                          color: _KpiDashboardScreenState._onSurface,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _KpiOutlineChip(label: data.type, color: data.accent),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              data.dateRange,
                              textAlign: TextAlign.right,
                              style: AppTypography.bodySmall.copyWith(
                                color: _KpiDashboardScreenState._onSurfaceMuted,
                              ),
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
        ),
      ),
    );
  }
}
