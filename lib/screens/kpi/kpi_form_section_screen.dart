import 'package:app_remake/screens/kpi/kpi_new_goal_screen.dart';
import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/kpi/kpi_shared_widgets.dart';
import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

class KpiFormSectionScreen extends StatefulWidget {
  const KpiFormSectionScreen({
    super.key,
    required this.groupName,
    this.flow = KpiStageFlow.objectiveSetting,
  });

  final String groupName;
  final KpiStageFlow flow;

  static const objSteps = ['G', 'S1', '1.1']; // obj form - 1 / 2 / 3
  static const prSteps = [
    'G',
    'S1',
    '1.1',
    '1.2',
    '1.3',
    '1.4',
    '1.5',
  ]; // pr form - 1…7

  List<String> get steps {
    return switch (flow) {
      KpiStageFlow.objectiveSetting => objSteps,
      KpiStageFlow.performanceReview || KpiStageFlow.test => prSteps,
    };
  }

  static void open(
    BuildContext context, {
    required String groupName,
    KpiStageFlow flow = KpiStageFlow.objectiveSetting,
  }) {
    Navigator.of(context).push(
      KpiSlideRoute(
        page: KpiFormSectionScreen(groupName: groupName, flow: flow),
      ),
    );
  }

  @override
  State<KpiFormSectionScreen> createState() => _KpiFormSectionScreenState();
}

class _KpiFormSectionScreenState extends State<KpiFormSectionScreen> {
  late final PageController _pageController;
  int _currentStep = 0;
  final _commentController = TextEditingController();

  static const _richtext =
      'Richtext Description: Establish high standards and processes to deliver '
      'consistent quality products and services, as well as excellent business '
      'performance that positively impacts our stakeholders.\n\n'
      'Behaviour Indicator:\n'
      '1. Sets and communicates clear, ambitious, and achievable performance goals\n'
      '2. Develops and implements comprehensive systems to monitor, measure, and enhance self/departmental performance\n'
      '3. Ensures himself/herself/the team is equipped with the necessary skills, knowledge, and resources to excel in the role\n'
      '4. Provides regular, constructive feedback or coach colleagues\n'
      '5. Demonstrates a strong focus on ensuring that the operations consistently exceed guest expectations';

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentStep);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _showApplicationNotes(BuildContext context) {
    _showKpiToolbarInfoSheet(context, _KpiToolbarSheet.applicationNotes);
  }

  void _showHowToRate(BuildContext context) {
    _showKpiToolbarInfoSheet(context, _KpiToolbarSheet.howToRate);
  }

  void _goToStep(int index) {
    setState(() => _currentStep = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void _sendKpi() {
    if (widget.flow != KpiStageFlow.objectiveSetting) {
      // pr form - 7 / test trailing action returns to its form composition page.
      Navigator.maybePop(context);
      return;
    }

    // obj form - 3 trailing action returns to form composition-obj.
    Navigator.maybePop(context);
  }

  void _showOthersRatingSheet() {
    _showKpiOthersRatingSheet(
      context,
      onReviewerTap: (reviewer) {
        Navigator.of(context).push(
          KpiSlideRoute(page: _KpiOthersRatingDetailScreen(reviewer: reviewer)),
        );
      },
    );
  }

  Widget _buildTestForm(BuildContext context) {
    return Scaffold(
      backgroundColor: KpiColors.background,
      appBar: KpiPrimaryAppBar(
        title: widget.groupName,
        onBack: () => Navigator.maybePop(context),
      ),
      body: _TestLongFormPage(
        richtext: _richtext,
        commentController: _commentController,
        onShowOthersRating: _showOthersRatingSheet,
        onApplicationNotes: () => _showApplicationNotes(context),
        onHowToRate: () => _showHowToRate(context),
        onSubmit: () => Navigator.maybePop(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.flow == KpiStageFlow.test) {
      return _buildTestForm(context);
    }

    final steps = widget.steps;
    final isLastStep = _currentStep == steps.length - 1;
    final showToolbar = _currentStep > 0;
    final contentBottomPadding = showToolbar
        ? KpiFormToolbar.floatingHeight
        : 24.0;
    final hasReviewPages = widget.flow != KpiStageFlow.objectiveSetting;
    final canAddGoal = widget.flow == KpiStageFlow.objectiveSetting;

    final pages = <Widget>[
      _GroupPage(
        richtext: _richtext,
        commentController: _commentController,
        onOpenGuideline: () => _openRichtextPage(context, _richtext),
        bottomPadding: 24,
      ),
      _SectionPage(
        richtext: _richtext,
        commentController: _commentController,
        onOpenGuideline: () => _openRichtextPage(context, _richtext),
        bottomPadding: contentBottomPadding,
      ),
      _KpiObjectivePage(
        richtext: _richtext,
        commentController: _commentController,
        onOpenGuideline: () => _openRichtextPage(context, _richtext),
        onEdit: () => KpiNewGoalScreen.open(context),
        bottomPadding: contentBottomPadding,
      ),
      if (hasReviewPages) ...[
        _HorizontalRadioPage(
          richtext: _richtext,
          commentController: _commentController,
          onOpenGuideline: () => _openRichtextPage(context, _richtext),
          bottomPadding: contentBottomPadding,
        ),
        _QuestionPage(
          title: 'Vertical Radio',
          richtext: _richtext,
          commentController: _commentController,
          onOpenGuideline: () => _openRichtextPage(context, _richtext),
          bottomPadding: contentBottomPadding,
          child: const _VerticalRadioRating(),
        ),
        _QuestionPage(
          title: 'Short Question',
          richtext: _richtext,
          commentController: _commentController,
          onOpenGuideline: () => _openRichtextPage(context, _richtext),
          bottomPadding: contentBottomPadding,
          child: const _ShortAnswerField(),
        ),
        _QuestionPage(
          title: 'Open Question',
          richtext: _richtext,
          commentController: _commentController,
          onOpenGuideline: () => _openRichtextPage(context, _richtext),
          bottomPadding: contentBottomPadding,
          child: const _ShortAnswerField(hint: 'Text 2 lines Auto Expand'),
        ),
      ],
    ];

    return Scaffold(
      backgroundColor: KpiColors.background,
      appBar: KpiFormSectionAppBar(
        title: widget.groupName,
        steps: steps,
        currentIndex: _currentStep,
        onStepTap: _goToStep,
        trailing: [
          if (isLastStep)
            IconButton(
              onPressed: _sendKpi,
              tooltip: 'Send',
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: const Icon(Icons.send, color: Colors.white, size: 24),
            ),
        ],
      ),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentStep = index),
            children: pages,
          ),
          if (showToolbar)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: KpiFormToolbar(
                onIntro: () => _showApplicationNotes(context),
                onGuideline: () => _showApplicationNotes(context),
                onHowToRate: () => _showHowToRate(context),
                onHints: () => _showApplicationNotes(context),
                onShowOthersRating: _showOthersRatingSheet,
                onAdd: canAddGoal ? () => KpiNewGoalScreen.open(context) : null,
              ),
            ),
        ],
      ),
    );
  }
}

enum _KpiToolbarSheet { applicationNotes, howToRate }

const _applicationNotesBody =
    '• Employees are the most valuable assets of an organisation. Harmonious labour relations can be strengthened through employers’ efforts in implementing enlightened human resource management practices, thereby building a stable working environment.\n\n'
    '• The Employment Ordinance (EO) provides the minimum standards on employment rights and benefits.\n\n'
    '• Employees are entitled to paid sick leave to guard against loss of earnings due to illness under stipulated conditions. As a matter of fact, many enlightened employers are offering sick leave benefits which are more generous than those provided under the EO in order to enhance staff commitment. The purpose of this guide is to provide some useful guidelines on human resource management practices relating to sick leave1.\n\n'
    '• TextTextText\n\n'
    '• TextTextText\n\n'
    '• 喜歡多少行都可以';

const _howToRateBody =
    'Very Poor (0.5)\nDescription. Richtext, display all.\n\n'
    'Very Poor (1)\nDescription. Richtext, display all.\n\n'
    'Poor (1.5)\nDescription. Richtext, display all.\n\n'
    'Poor (2)\nDescription. Richtext, display all.\n\n'
    'Average (2.5)\nDescription. Richtext, display all.\n\n'
    'Average (3)\nDescription. Richtext, display all.\n\n'
    'Good (3.5)\nDescription. Richtext, display all.\n\n'
    'Good (4)\nDescription. Richtext, display all.\n\n'
    'Good (4.5)\nDescription. Richtext, display all.\n\n'
    'Excellent (5)\nDescription. Richtext, display all.';

const _otherRatingKpiTitle = 'Grow GOR above Budget Use % in KPI Score';

void _showKpiToolbarInfoSheet(BuildContext context, _KpiToolbarSheet sheet) {
  final copy = switch (sheet) {
    _KpiToolbarSheet.applicationNotes => ('Title', _applicationNotesBody),
    _KpiToolbarSheet.howToRate => ('How to rate', _howToRateBody),
  };

  showKpiInfoSheet(context, title: copy.$1, body: copy.$2);
}

const _otherRatings = [
  _OtherRatingData(
    name: 'Jack Samuel Adams',
    role: 'Manager',
    score: '4.0',
    comment:
        'Strong performance with clear evidence across the behaviour indicators.',
  ),
  _OtherRatingData(
    name: 'Emily Wong',
    role: 'Reviewer',
    score: '3.5',
    comment: 'Meets expectations and provides consistent supporting examples.',
  ),
  _OtherRatingData(
    name: 'Michael Chan',
    role: 'Reviewer',
    score: '4.5',
    comment: 'Excellent contribution and strong alignment with the KPI.',
  ),
];

class _OtherRatingData {
  const _OtherRatingData({
    required this.name,
    required this.role,
    required this.score,
    required this.comment,
  });

  final String name;
  final String role;
  final String score;
  final String comment;
}

Future<void> _showKpiOthersRatingSheet(
  BuildContext context, {
  required ValueChanged<_OtherRatingData> onReviewerTap,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Others\' Comments',
                        style: AppTypography.titleMedium.copyWith(
                          color: KpiColors.onSurface,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              for (final reviewer in _otherRatings)
                _OtherRatingTile(
                  reviewer: reviewer,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    onReviewerTap(reviewer);
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}

class _OtherRatingTile extends StatelessWidget {
  const _OtherRatingTile({required this.reviewer, required this.onTap});

  final _OtherRatingData reviewer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _otherRatingKpiTitle,
                    style: AppTypography.titleMedium.copyWith(
                      color: KpiColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: KpiColors.primary.withValues(
                          alpha: 0.12,
                        ),
                        child: Text(
                          reviewer.name.characters.first,
                          style: AppTypography.titleSmall.copyWith(
                            color: KpiColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          reviewer.name,
                          style: AppTypography.titleSmall.copyWith(
                            color: KpiColors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        '(2) Poor',
                        style: AppTypography.titleMedium.copyWith(
                          color: const Color(0xFFFFC107),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    reviewer.comment,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySmall.copyWith(
                      color: KpiColors.onSurfaceVariant,
                      height: 16 / 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: KpiColors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

class _KpiOthersRatingDetailScreen extends StatelessWidget {
  const _KpiOthersRatingDetailScreen({required this.reviewer});

  final _OtherRatingData reviewer;

  void _showApplicationNotes(BuildContext context) {
    _showKpiToolbarInfoSheet(context, _KpiToolbarSheet.applicationNotes);
  }

  void _showHowToRate(BuildContext context) {
    _showKpiToolbarInfoSheet(context, _KpiToolbarSheet.howToRate);
  }

  void _showOthersRatingSheet(BuildContext context) {
    _showKpiOthersRatingSheet(
      context,
      onReviewerTap: (reviewer) {
        Navigator.of(context).pushReplacement(
          KpiSlideRoute(page: _KpiOthersRatingDetailScreen(reviewer: reviewer)),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KpiColors.background,
      appBar: KpiPrimaryAppBar(
        title: reviewer.name,
        onBack: () => Navigator.maybePop(context),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(
              bottom: KpiFormToolbar.floatingHeight,
            ),
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _otherRatingKpiTitle,
                      style: AppTypography.titleMedium.copyWith(
                        color: KpiColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const _WeightPill(label: 'Weight: 50%'),
                        const Spacer(),
                        Text(
                          'Rating ${reviewer.score}',
                          style: AppTypography.titleSmall.copyWith(
                            color: KpiColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _RichtextBlock(
                      text: _KpiFormSectionScreenState._richtext,
                      onOpen: () => _openRichtextPage(
                        context,
                        _KpiFormSectionScreenState._richtext,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Reviewer Comment',
                      style: AppTypography.titleMedium.copyWith(
                        color: KpiColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      reviewer.comment,
                      style: AppTypography.bodyMedium.copyWith(
                        color: KpiColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: KpiFormToolbar(
              onIntro: () => _showApplicationNotes(context),
              onGuideline: () => _showApplicationNotes(context),
              onHowToRate: () => _showHowToRate(context),
              onHints: () => _showApplicationNotes(context),
              onShowOthersRating: () => _showOthersRatingSheet(context),
            ),
          ),
        ],
      ),
    );
  }
}

void _openRichtextPage(BuildContext context, String text) {
  Navigator.of(
    context,
  ).push(KpiSlideRoute(page: _RichtextDetailScreen(text: text)));
}

class _RichtextDetailScreen extends StatelessWidget {
  const _RichtextDetailScreen({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: KpiPrimaryAppBar(
        title: 'Richtext Description',
        onBack: () => Navigator.maybePop(context),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            text,
            style: AppTypography.bodyMedium.copyWith(
              height: 18 / 14,
              color: KpiColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _TestLongFormPage extends StatelessWidget {
  const _TestLongFormPage({
    required this.richtext,
    required this.commentController,
    required this.onShowOthersRating,
    required this.onApplicationNotes,
    required this.onHowToRate,
    required this.onSubmit,
  });

  final String richtext;
  final TextEditingController commentController;
  final VoidCallback onShowOthersRating;
  final VoidCallback onApplicationNotes;
  final VoidCallback onHowToRate;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _TestFormBlock(
          title: 'KPI Name',
          richtext: richtext,
          onShowOthersRating: onShowOthersRating,
          onApplicationNotes: onApplicationNotes,
          onHowToRate: onHowToRate,
          children: const [_TestCommentField()],
        ),
        _TestFormBlock(
          title: 'Personal Fields',
          richtext: richtext,
          onShowOthersRating: onShowOthersRating,
          onApplicationNotes: onApplicationNotes,
          onHowToRate: onHowToRate,
          children: const [
            _TestReadOnlyField(label: 'Personal Fields'),
            _TestSectionTitle('Rating'),
            _TestRatingOptions(),
            _TestCommentField(),
          ],
        ),
        _TestFormBlock(
          title: 'Text Field',
          richtext: richtext,
          onShowOthersRating: onShowOthersRating,
          onApplicationNotes: onApplicationNotes,
          onHowToRate: onHowToRate,
          children: const [
            _TestReadOnlyField(label: 'Selected (3)'),
            _TestCommentField(),
          ],
        ),
        _TestFormBlock(
          title: 'Question Name',
          richtext: richtext,
          onShowOthersRating: onShowOthersRating,
          onApplicationNotes: onApplicationNotes,
          onHowToRate: onHowToRate,
          children: const [
            _TestSectionTitle('Rating'),
            _TestLargeTextField(),
            _TestCommentField(),
          ],
        ),
        _TestFormBlock(
          title: 'More Question',
          richtext: richtext,
          onShowOthersRating: onShowOthersRating,
          onApplicationNotes: onApplicationNotes,
          onHowToRate: onHowToRate,
          children: const [
            _TestSectionTitle('Rating'),
            _TestReadOnlyField(label: 'Text 5 lines Auto Expand'),
            _TestCommentField(),
          ],
        ),
        Container(
          color: KpiColors.background,
          padding: const EdgeInsets.all(24),
          child: SafeArea(
            top: false,
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: KpiColors.secondary,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  textStyle: AppTypography.titleMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onPressed: onSubmit,
                child: const Text('Submit'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TestFormBlock extends StatelessWidget {
  const _TestFormBlock({
    required this.title,
    required this.richtext,
    required this.onShowOthersRating,
    required this.onApplicationNotes,
    required this.onHowToRate,
    required this.children,
  });

  final String title;
  final String richtext;
  final VoidCallback onShowOthersRating;
  final VoidCallback onApplicationNotes;
  final VoidCallback onHowToRate;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.titleMedium.copyWith(
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              const _WeightPill(label: 'Weight: 50%'),
              const SizedBox(height: 16),
              _RichtextBlock(
                text: richtext,
                onOpen: () => _openRichtextPage(context, richtext),
              ),
              const SizedBox(height: 12),
              _TestSectionToolbar(
                onShowOthersRating: onShowOthersRating,
                onIntro: onApplicationNotes,
                onGuideline: onApplicationNotes,
                onHints: onApplicationNotes,
                onHowToRate: onHowToRate,
              ),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _TestSectionToolbar extends StatelessWidget {
  const _TestSectionToolbar({
    required this.onShowOthersRating,
    required this.onIntro,
    required this.onGuideline,
    required this.onHints,
    required this.onHowToRate,
  });

  final VoidCallback onShowOthersRating;
  final VoidCallback onIntro;
  final VoidCallback onGuideline;
  final VoidCallback onHints;
  final VoidCallback onHowToRate;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFE0E0E0),
          borderRadius: BorderRadius.circular(99),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _TestSectionToolbarButton(
                icon: Icons.person_search_outlined,
                tooltip: 'Show others\' rating',
                onTap: onShowOthersRating,
              ),
              _TestSectionToolbarButton(
                icon: Icons.notes_outlined,
                tooltip: 'Intro',
                onTap: onIntro,
              ),
              _TestSectionToolbarButton(
                icon: Icons.info_outline,
                tooltip: 'Guideline',
                onTap: onGuideline,
              ),
              _TestSectionToolbarButton(
                icon: Icons.lightbulb_outline,
                tooltip: 'Hints',
                onTap: onHints,
              ),
              _TestSectionToolbarButton(
                icon: Icons.help,
                tooltip: 'How to rate',
                onTap: onHowToRate,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TestSectionToolbarButton extends StatelessWidget {
  const _TestSectionToolbarButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(32),
        child: SizedBox(
          width: 36,
          height: 32,
          child: Icon(icon, size: 20, color: KpiColors.onSurface),
        ),
      ),
    );
  }
}

class _TestSectionTitle extends StatelessWidget {
  const _TestSectionTitle(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: AppTypography.titleMedium.copyWith(color: KpiColors.onSurface),
      ),
    );
  }
}

class _TestReadOnlyField extends StatelessWidget {
  const _TestReadOnlyField({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        enabled: false,
        decoration: InputDecoration(
          hintText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0x42000000)),
          ),
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }
}

class _TestLargeTextField extends StatelessWidget {
  const _TestLargeTextField();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: TextField(
        minLines: 6,
        maxLines: 10,
        decoration: InputDecoration(
          hintText: 'Text 10 lines Auto Expand',
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.all(12),
        ),
      ),
    );
  }
}

class _TestCommentField extends StatelessWidget {
  const _TestCommentField();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 8, bottom: 8),
      child: TextField(
        minLines: 1,
        maxLines: 3,
        decoration: InputDecoration(
          labelText: 'Comment',
          hintText: 'Comment',
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.all(12),
        ),
      ),
    );
  }
}

class _TestRatingOptions extends StatelessWidget {
  const _TestRatingOptions();

  static const _options = [
    (1, 'Very Poor', Color(0xFFF44336)),
    (2, 'Poor', Color(0xFFFBC02D)),
    (3, 'Average', Color(0xFF4CAF50)),
    (4, 'Good', Color(0xFF00BCD4)),
    (5, 'Excellent', Color(0xFF673AB7)),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          for (final option in _options)
            _RatingRadioRow(
              selected: option.$1 == 3,
              number: option.$1,
              label: option.$2,
              color: option.$3,
              onTap: () {},
            ),
        ],
      ),
    );
  }
}

class _GroupPage extends StatelessWidget {
  const _GroupPage({
    required this.richtext,
    required this.commentController,
    required this.onOpenGuideline,
    required this.bottomPadding,
  });

  final String richtext;
  final TextEditingController commentController;
  final VoidCallback onOpenGuideline;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(bottom: bottomPadding),
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Group Name',
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 22 / 16,
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              const _WeightPill(label: 'Weight: 50%'),
              const SizedBox(height: 16),
              _RichtextBlock(text: richtext, onOpen: onOpenGuideline),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionPage extends StatelessWidget {
  const _SectionPage({
    required this.richtext,
    required this.commentController,
    required this.onOpenGuideline,
    required this.bottomPadding,
  });

  final String richtext;
  final TextEditingController commentController;
  final VoidCallback onOpenGuideline;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(bottom: bottomPadding),
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Section Name',
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 22 / 16,
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              const _WeightPill(label: 'Weight: 50%'),
              const SizedBox(height: 16),
              _RichtextBlock(text: richtext, onOpen: onOpenGuideline),
            ],
          ),
        ),
        _CommentBlock(controller: commentController),
      ],
    );
  }
}

class _KpiObjectivePage extends StatelessWidget {
  const _KpiObjectivePage({
    required this.richtext,
    required this.commentController,
    required this.onOpenGuideline,
    required this.onEdit,
    required this.bottomPadding,
  });

  final String richtext;
  final TextEditingController commentController;
  final VoidCallback onOpenGuideline;
  final VoidCallback onEdit;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(bottom: bottomPadding),
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'KPI Name',
                style: AppTypography.titleMedium.copyWith(
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    'Weight',
                    style: AppTypography.titleSmall.copyWith(
                      fontWeight: FontWeight.w500,
                      color: KpiColors.onSurface,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 60,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0x42000000)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '50',
                            style: AppTypography.bodyLarge.copyWith(
                              color: KpiColors.onSurface,
                            ),
                          ),
                          TextSpan(
                            text: ' %',
                            style: AppTypography.bodyLarge.copyWith(
                              color: KpiColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Spacer(),
                  KpiSquareActionButton(
                    color: KpiColors.primary,
                    icon: Icons.edit_outlined,
                    onTap: onEdit,
                  ),
                  const SizedBox(width: 8),
                  const KpiSquareActionButton(
                    color: KpiColors.error,
                    icon: Icons.delete_outline,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _KpiMetaRow(icon: Icons.gps_fixed, label: '\$100,000'),
              const SizedBox(height: 8),
              const _KpiMetaRow(
                icon: Icons.calendar_today_outlined,
                label:
                    'Period: YYYY/MM/DD-YYYY/MM/DD fixed section/年初被評人自己加才有這行',
              ),
              const SizedBox(height: 8),
              const _KpiAttachmentRow(
                filenames: ['filename.pdf', 'filename.pdf'],
              ),
              const SizedBox(height: 16),
              _RichtextBlock(text: richtext, onOpen: onOpenGuideline),
            ],
          ),
        ),
        _CommentBlock(controller: commentController),
      ],
    );
  }
}

class _QuestionPage extends StatelessWidget {
  const _QuestionPage({
    required this.title,
    required this.richtext,
    required this.commentController,
    required this.onOpenGuideline,
    required this.bottomPadding,
    required this.child,
  });

  final String title;
  final String richtext;
  final TextEditingController commentController;
  final VoidCallback onOpenGuideline;
  final double bottomPadding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(bottom: bottomPadding),
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.titleMedium.copyWith(
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              const _WeightPill(label: 'Weight: 50%'),
              const SizedBox(height: 16),
              _RichtextBlock(text: richtext, onOpen: onOpenGuideline),
              const SizedBox(height: 16),
              Text(
                'Rating',
                style: AppTypography.titleMedium.copyWith(
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              child,
            ],
          ),
        ),
        _CommentBlock(controller: commentController),
      ],
    );
  }
}

class _HorizontalRadioPage extends StatefulWidget {
  const _HorizontalRadioPage({
    required this.richtext,
    required this.commentController,
    required this.onOpenGuideline,
    required this.bottomPadding,
  });

  final String richtext;
  final TextEditingController commentController;
  final VoidCallback onOpenGuideline;
  final double bottomPadding;

  @override
  State<_HorizontalRadioPage> createState() => _HorizontalRadioPageState();
}

class _HorizontalRadioPageState extends State<_HorizontalRadioPage> {
  int _selected = 2;

  static const _options = [
    (1, 'Very Poor', Color(0xFFF44336)),
    (2, 'Poor', Color(0xFFFBC02D)),
    (3, 'Average', Color(0xFF4CAF50)),
    (4, 'Good', Color(0xFF00BCD4)),
    (5, 'Excellent', Color(0xFF673AB7)),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(bottom: widget.bottomPadding),
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Horizonal Radio',
                style: AppTypography.titleMedium.copyWith(
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              const _WeightPill(label: 'Weight: 50%'),
              const SizedBox(height: 16),
              _RichtextBlock(
                text: widget.richtext,
                onOpen: widget.onOpenGuideline,
              ),
              const SizedBox(height: 16),
              Text(
                'Rating',
                style: AppTypography.titleMedium.copyWith(
                  color: KpiColors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              for (final option in _options)
                _RatingRadioRow(
                  selected: _selected == option.$1,
                  number: option.$1,
                  label: option.$2,
                  color: option.$3,
                  onTap: () => setState(() => _selected = option.$1),
                ),
            ],
          ),
        ),
        _CommentBlock(controller: widget.commentController),
      ],
    );
  }
}

class _VerticalRadioRating extends StatefulWidget {
  const _VerticalRadioRating();

  @override
  State<_VerticalRadioRating> createState() => _VerticalRadioRatingState();
}

class _VerticalRadioRatingState extends State<_VerticalRadioRating> {
  int _selected = 3;

  static const _options = [
    (1, 'Very Poor', Color(0xFFF44336)),
    (2, 'Poor', Color(0xFFFBC02D)),
    (3, 'Average', Color(0xFF4CAF50)),
    (4, 'Good', Color(0xFF00BCD4)),
    (5, 'Excellent', Color(0xFF673AB7)),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final option in _options)
          _RatingRadioRow(
            selected: _selected == option.$1,
            number: option.$1,
            label: option.$2,
            color: option.$3,
            onTap: () => setState(() => _selected = option.$1),
          ),
      ],
    );
  }
}

class _RatingRadioRow extends StatelessWidget {
  const _RatingRadioRow({
    required this.selected,
    required this.number,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final bool selected;
  final int number;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? KpiColors.primary.withValues(alpha: 0.1) : Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Color(0x1F000000))),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                size: 20,
                color: selected
                    ? KpiColors.primary
                    : KpiColors.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '($number) $label',
                      style: AppTypography.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: color,
                        height: 20 / 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Description. Richtext, display all.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: KpiColors.onSurfaceVariant,
                        height: 20 / 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShortAnswerField extends StatelessWidget {
  const _ShortAnswerField({this.hint = 'Text 2 lines Auto Expand'});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      minLines: 2,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTypography.bodyLarge.copyWith(
          color: KpiColors.onSurfaceMuted,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0x42000000)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0x42000000)),
        ),
        contentPadding: const EdgeInsets.all(12),
      ),
    );
  }
}

class _WeightPill extends StatelessWidget {
  const _WeightPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: AppTypography.bodySmall.copyWith(color: KpiColors.onSurface),
      ),
    );
  }
}

class _RichtextBlock extends StatelessWidget {
  const _RichtextBlock({required this.text, required this.onOpen});

  final String text;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(4),
        child: SizedBox(
          height: 120,
          child: Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.only(right: 28),
                  child: Text(
                    text,
                    maxLines: 6,
                    overflow: TextOverflow.fade,
                    style: AppTypography.bodyMedium.copyWith(
                      height: 18 / 14,
                      color: KpiColors.onSurface,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: KpiAppBarActionButton(
                  icon: Icons.keyboard_arrow_right,
                  iconSize: 20,
                  color: KpiColors.primary,
                  onPressed: onOpen,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 30,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.white.withValues(alpha: 0), Colors.white],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CommentBlock extends StatelessWidget {
  const _CommentBlock({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Comment',
            style: AppTypography.titleMedium.copyWith(
              color: KpiColors.onSurface,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: controller,
            minLines: 3,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: 'Comment',
              hintStyle: AppTypography.bodyLarge.copyWith(
                color: Colors.black38,
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Color(0x42000000)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiMetaRow extends StatelessWidget {
  const _KpiMetaRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: KpiColors.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: AppTypography.bodyMedium.copyWith(
              color: KpiColors.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}

class _KpiAttachmentRow extends StatelessWidget {
  const _KpiAttachmentRow({required this.filenames});

  final List<String> filenames;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.attach_file,
          size: 16,
          color: KpiColors.onSurfaceVariant,
        ),
        const SizedBox(width: 8),
        for (var i = 0; i < filenames.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Text(
            filenames[i],
            style: AppTypography.bodyMedium.copyWith(
              color: KpiColors.onSurface,
            ),
          ),
        ],
      ],
    );
  }
}
