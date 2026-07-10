import 'package:app_remake/theme/app_typography.dart';
import 'package:flutter/material.dart';

class KpiColors {
  KpiColors._();

  static const primary = Color(0xFF0F46C1);
  static const secondary = Color(0xFF389BE3);
  static const background = Color(0xFFF5F5F5);
  static const headerBg = Color(0xFFFAFAFA);
  static const onSurface = Color(0xDE000000);
  static const onSurfaceVariant = Color(0x8A000000);
  static const onSurfaceMuted = Color(0x73000000);
  static const error = Color(0xFFFF5252);
  static const success = Color(0xFF12B282);
  static const stepInactive = Color(0xFFBDBDBD);
}

class KpiPrimaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const KpiPrimaryAppBar({
    super.key,
    required this.title,
    required this.onBack,
    this.trailing = const [],
  });

  final String title;
  final VoidCallback onBack;
  final List<Widget> trailing;

  static const toolbarHeight = 64.0;

  @override
  Size get preferredSize => const Size.fromHeight(toolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: KpiColors.primary,
      child: SafeArea(
        bottom: false,
        child: KpiAppBarTop(title: title, onBack: onBack, trailing: trailing),
      ),
    );
  }
}

/// Figma `AppBar - Top` (63698:19095): 64dp toolbar, 24dp back icon, 24dp gap.
class KpiAppBarTop extends StatelessWidget {
  const KpiAppBarTop({
    super.key,
    required this.title,
    this.onBack,
    this.showBack = true,
    this.trailing = const [],
    this.iconColor = Colors.white,
    this.titleColor = Colors.white,
  });

  final String title;
  final VoidCallback? onBack;
  final bool showBack;
  final List<Widget> trailing;
  final Color iconColor;
  final Color titleColor;

  @override
  Widget build(BuildContext context) {
    final hasBack = showBack && onBack != null;

    return SizedBox(
      height: KpiPrimaryAppBar.toolbarHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            if (hasBack) ...[
              KpiAppBarBackButton(onPressed: onBack!, color: iconColor),
              const SizedBox(width: 24),
            ],
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleMedium.copyWith(
                  color: titleColor,
                  height: 1.2,
                ),
              ),
            ),
            if (trailing.isNotEmpty) ...[
              const SizedBox(width: 8),
              for (var i = 0; i < trailing.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                trailing[i],
              ],
            ],
          ],
        ),
      ),
    );
  }
}

/// Figma back button: 24dp `arrow_back_ios` in a circular 24dp control.
class KpiAppBarBackButton extends StatelessWidget {
  const KpiAppBarBackButton({
    super.key,
    required this.onPressed,
    this.color = Colors.white,
  });

  final VoidCallback onPressed;
  final Color color;

  static const _size = 24.0;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: _size,
          height: _size,
          child: Center(
            child: Transform.translate(
              offset: const Offset(-4, 0),
              child: Icon(Icons.arrow_back_ios, color: color, size: _size),
            ),
          ),
        ),
      ),
    );
  }
}

/// Figma app-bar action control: 24dp circular button (send / chevron / etc).
class KpiAppBarActionButton extends StatelessWidget {
  const KpiAppBarActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color = Colors.white,
    this.iconSize = 24,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color color;
  final double iconSize;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final child = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 24,
          height: 24,
          child: Icon(icon, color: color, size: iconSize),
        ),
      ),
    );

    if (tooltip == null) {
      return child;
    }

    return Tooltip(message: tooltip!, child: child);
  }
}

/// Figma `Appbar＋Stepper` header: blue app bar over white stepper row.
class KpiFormSectionAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const KpiFormSectionAppBar({
    super.key,
    required this.title,
    required this.steps,
    required this.currentIndex,
    required this.onStepTap,
    this.trailing = const [],
  });

  final String title;
  final List<String> steps;
  final int currentIndex;
  final ValueChanged<int> onStepTap;
  final List<Widget> trailing;

  static const stepperHeight = 56.0;

  @override
  Size get preferredSize =>
      const Size.fromHeight(KpiPrimaryAppBar.toolbarHeight + stepperHeight);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ColoredBox(
              color: KpiColors.primary,
              child: SizedBox(
                height: KpiPrimaryAppBar.toolbarHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.titleMedium.copyWith(
                            color: Colors.white,
                            height: 1.2,
                          ),
                        ),
                      ),
                      ...trailing,
                    ],
                  ),
                ),
              ),
            ),
            KpiFormStepperBar(
              steps: steps,
              currentIndex: currentIndex,
              onStepTap: onStepTap,
            ),
          ],
        ),
      ),
    );
  }
}

class KpiFormStepperBar extends StatelessWidget {
  const KpiFormStepperBar({
    super.key,
    required this.steps,
    required this.currentIndex,
    required this.onStepTap,
  });

  final List<String> steps;
  final int currentIndex;
  final ValueChanged<int> onStepTap;

  @override
  Widget build(BuildContext context) {
    final compact = steps.length > 3;
    final dotSize = compact ? 28.0 : 32.0;
    final fontSize = compact ? 12.0 : 16.0;

    return SizedBox(
      height: KpiFormSectionAppBar.stepperHeight,
      child: ColoredBox(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              for (var i = 0; i < steps.length; i++) ...[
                _KpiStepDot(
                  label: steps[i],
                  active: i == currentIndex,
                  size: dotSize,
                  fontSize: fontSize,
                  onTap: () => onStepTap(i),
                ),
                if (i < steps.length - 1)
                  Expanded(
                    child: Container(
                      height: 1,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      color: Colors.black12,
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _KpiStepDot extends StatelessWidget {
  const _KpiStepDot({
    required this.label,
    required this.active,
    required this.onTap,
    this.size = 32,
    this.fontSize = 16,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final double size;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? KpiColors.primary : KpiColors.stepInactive,
          shape: BoxShape.circle,
        ),
        child: Text(
          label,
          style: AppTypography.labelMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: fontSize,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}

class KpiLightAppBar extends StatelessWidget implements PreferredSizeWidget {
  const KpiLightAppBar({
    super.key,
    required this.title,
    required this.onBack,
    this.backgroundColor = Colors.white,
    this.trailing = const [],
  });

  final String title;
  final VoidCallback onBack;
  final Color backgroundColor;
  final List<Widget> trailing;

  @override
  Size get preferredSize =>
      const Size.fromHeight(KpiPrimaryAppBar.toolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      child: SafeArea(
        bottom: false,
        child: KpiAppBarTop(
          title: title,
          onBack: onBack,
          trailing: trailing,
          iconColor: KpiColors.onSurface,
          titleColor: KpiColors.onSurface,
        ),
      ),
    );
  }
}

/// Figma square action button: 36dp, 6dp padding, 24dp icon (edit/delete/forward).
class KpiSquareActionButton extends StatelessWidget {
  const KpiSquareActionButton({
    super.key,
    required this.color,
    required this.icon,
    this.onTap,
  });

  final Color color;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}

/// Floating KPI toolbar based on the Figma `toolbar` symbol (63686:158029).
/// Renders without a full-width background — only the pill and FAB float.
class KpiFormToolbar extends StatelessWidget {
  const KpiFormToolbar({
    super.key,
    this.onIntro,
    this.onGuideline,
    this.onHowToRate,
    this.onHints,
    this.onShowOthersRating,
    this.onAdd,
  });

  final VoidCallback? onIntro;
  final VoidCallback? onGuideline;
  final VoidCallback? onHowToRate;
  final VoidCallback? onHints;
  final VoidCallback? onShowOthersRating;
  final VoidCallback? onAdd;

  /// Reserve this space at the bottom of scrollable content when the toolbar
  /// is shown, so content is not hidden behind the floating controls.
  static const double floatingHeight = 88;

  static const _pillColor = Color(0xFFE0E0E0);
  static const _floatingShadow = [
    BoxShadow(color: Color(0x1F000000), blurRadius: 3, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x24000000), blurRadius: 1, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x33000000), blurRadius: 1, offset: Offset(0, 2)),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: _pillColor,
                borderRadius: BorderRadius.circular(99),
                boxShadow: _floatingShadow,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ToolbarIconButton(
                      icon: Icons.person_search_outlined,
                      tooltip: 'Show others\' rating',
                      onTap: onShowOthersRating,
                    ),
                    const SizedBox(width: 4),
                    _ToolbarIconButton(
                      icon: Icons.notes_outlined,
                      tooltip: 'Intro',
                      onTap: onIntro,
                    ),
                    const SizedBox(width: 4),
                    _ToolbarIconButton(
                      icon: Icons.info_outline,
                      tooltip: 'Guideline',
                      onTap: onGuideline,
                    ),
                    const SizedBox(width: 4),
                    _ToolbarIconButton(
                      icon: Icons.lightbulb_outline,
                      tooltip: 'Hints',
                      onTap: onHints,
                    ),
                    const SizedBox(width: 4),
                    _ToolbarHelpIcon(
                      onTap: onHowToRate,
                      tooltip: 'How to rate',
                    ),
                  ],
                ),
              ),
            ),
            if (onAdd != null) ...[
              const SizedBox(width: 16),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: KpiColors.primary,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: _floatingShadow,
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onAdd,
                    borderRadius: BorderRadius.circular(16),
                    child: const Tooltip(
                      message: 'Add',
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: Icon(Icons.add, color: Colors.white, size: 24),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ToolbarIconButton extends StatelessWidget {
  const _ToolbarIconButton({
    required this.icon,
    required this.tooltip,
    this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(icon, size: 24, color: KpiColors.onSurface),
        ),
      ),
    );
  }
}

class _ToolbarHelpIcon extends StatelessWidget {
  const _ToolbarHelpIcon({this.onTap, this.tooltip = 'Guideline'});

  final VoidCallback? onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        child: const SizedBox(
          width: 48,
          height: 48,
          child: Center(child: _HelpGlyph()),
        ),
      ),
    );
  }
}

class _HelpGlyph extends StatelessWidget {
  const _HelpGlyph();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: KpiColors.onSurface,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        '?',
        style: AppTypography.labelMedium.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}

Future<void> showKpiInfoSheet(
  BuildContext context, {
  required String title,
  required String body,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: AppTypography.titleMedium.copyWith(
                          color: KpiColors.onSurface,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  children: [
                    Text(
                      body,
                      style: AppTypography.bodyMedium.copyWith(
                        color: KpiColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

class KpiWeightBadge extends StatelessWidget {
  const KpiWeightBadge({
    super.key,
    required this.label,
    this.editable = false,
    this.dark = true,
  });

  final String label;
  final bool editable;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final bg = dark ? KpiColors.onSurfaceVariant : Colors.transparent;
    final fg = dark ? KpiColors.headerBg : KpiColors.onSurface;
    final border = dark ? null : Border.all(color: Colors.black12);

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
            label,
            style: AppTypography.labelSmall.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              height: 16 / 11,
              color: fg,
            ),
          ),
          if (editable) ...[
            const SizedBox(width: 4),
            Icon(Icons.edit, size: 16, color: fg),
          ],
        ],
      ),
    );
  }
}

class KpiStadiumButton extends StatelessWidget {
  const KpiStadiumButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: KpiColors.secondary,
          disabledBackgroundColor: KpiColors.secondary.withValues(alpha: 0.38),
          foregroundColor: Colors.white,
          elevation: enabled ? 4 : 0,
          shape: const StadiumBorder(),
          textStyle: AppTypography.titleMedium.copyWith(
            fontWeight: FontWeight.w500,
            letterSpacing: 0.2,
            height: 1,
          ),
        ),
        child: Text(label),
      ),
    );
  }
}
