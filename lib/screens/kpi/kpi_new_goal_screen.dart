import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/kpi/kpi_shared_widgets.dart';
import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

class KpiNewGoalScreen extends StatefulWidget {
  const KpiNewGoalScreen({super.key});

  static void open(BuildContext context) {
    Navigator.of(context).push(KpiSlideRoute(page: const KpiNewGoalScreen()));
  }

  @override
  State<KpiNewGoalScreen> createState() => _KpiNewGoalScreenState();
}

class _KpiNewGoalScreenState extends State<KpiNewGoalScreen> {
  bool _quantifiable = true;
  int _weight = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: KpiLightAppBar(
        title: 'New Goal',
        onBack: () => Navigator.maybePop(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _LabeledField(
                  label: 'Title',
                  required: true,
                  child: const TextField(decoration: InputDecoration(hintText: 'Text')),
                ),
                const SizedBox(height: 24),
                _LabeledField(
                  label: 'Description',
                  child: const TextField(
                    minLines: 3,
                    maxLines: 4,
                    decoration: InputDecoration(hintText: 'Text'),
                  ),
                ),
                const SizedBox(height: 24),
                _LabeledField(
                  label: 'Weight',
                  child: _StepperField(
                    value: _weight,
                    onChanged: (value) => setState(() => _weight = value),
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Switch(
                      value: _quantifiable,
                      activeTrackColor: KpiColors.success.withValues(alpha: 0.5),
                      activeThumbColor: KpiColors.success,
                      onChanged: (value) => setState(() => _quantifiable = value),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Quantifiable',
                      style: AppTypography.titleMedium.copyWith(
                        color: KpiColors.onSurface,
                      ),
                    ),
                  ],
                ),
                if (_quantifiable) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.black12,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Column(
                      children: [
                        _LabeledField(
                          label: 'Quantify Type',
                          required: true,
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: 'Text',
                              suffixIcon: Icon(Icons.arrow_drop_down),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        _LabeledField(
                          label: 'Quantify value',
                          required: true,
                          child: _StepperField(
                            value: 0,
                            onChanged: (_) {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 32),
                _LabeledField(
                  label: 'Start Date',
                  child: const TextField(decoration: InputDecoration(hintText: 'Text')),
                ),
                const SizedBox(height: 24),
                _LabeledField(
                  label: 'Due Date',
                  child: const TextField(decoration: InputDecoration(hintText: 'Text')),
                ),
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.04),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: KpiColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {},
                          icon: const Icon(Icons.attach_file, size: 20),
                          label: const Text('Attachment'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Hints, 如upload file size限制',
                        style: AppTypography.bodySmall.copyWith(
                          color: Colors.black38,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _AttachmentRow(name: 'FileName.png', size: '1.8 MB'),
                      _AttachmentRow(name: 'FileName.png', size: '1.8 MB'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: KpiColors.background,
            padding: const EdgeInsets.all(24),
            child: SafeArea(
              top: false,
              child: KpiStadiumButton(
                label: 'Create',
                onPressed: () {
                  Navigator.maybePop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Goal created — draft flow'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.child,
    this.required = false,
  });

  final String label;
  final Widget child;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Text.rich(
            TextSpan(
              children: [
                if (required)
                  TextSpan(
                    text: '*',
                    style: AppTypography.bodySmall.copyWith(color: KpiColors.error),
                  ),
                TextSpan(
                  text: label,
                  style: AppTypography.bodySmall.copyWith(color: KpiColors.onSurface),
                ),
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _StepperField extends StatelessWidget {
  const _StepperField({
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0x42000000)),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: () => onChanged(value - 1),
            icon: const Icon(Icons.remove),
            constraints: const BoxConstraints.tightFor(width: 24, height: 24),
            padding: EdgeInsets.zero,
          ),
          Expanded(
            child: Text(
              value == 0 ? 'Num' : '$value',
              textAlign: TextAlign.center,
              style: AppTypography.bodyLarge.copyWith(color: KpiColors.onSurface),
            ),
          ),
          IconButton(
            onPressed: () => onChanged(value + 1),
            icon: const Icon(Icons.add),
            constraints: const BoxConstraints.tightFor(width: 24, height: 24),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

class _AttachmentRow extends StatelessWidget {
  const _AttachmentRow({required this.name, required this.size});

  final String name;
  final String size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.image_outlined),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTypography.bodyLarge.copyWith(
                    color: KpiColors.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
                Text(
                  size,
                  style: AppTypography.bodySmall.copyWith(color: Colors.black38),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.close, color: KpiColors.primary),
          ),
        ],
      ),
    );
  }
}
