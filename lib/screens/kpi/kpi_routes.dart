import 'package:flutter/material.dart';

/// Figma Section 6 renamed frames — Task-card entry flows.
enum KpiStageFlow {
  /// Blue arrows: Card 1 → `stage info-obj` → `form composition-obj`
  /// → `obj form - 1/2/3` → `Acknowledging-1` / `Acknowledging-2`
  objectiveSetting,

  /// Red arrows: Card 2 → `stage info pr` → `form composition pr`
  /// → `pr form - 1…7`
  performanceReview,

  /// Card 3 → `stage info test` → `form composition test` → `test`.
  test,
}

class KpiRouteNames {
  static const dashboard = 'home';
  static const acknowledging = 'Acknowledging-1';
}

/// Figma frame name map used by App Preview copy.
class KpiFigmaFrames {
  static const home = 'home';
  static const stageInfoObj = 'stage info-obj';
  static const formCompositionObj = 'form composition-obj';
  static const objForm1 = 'obj form - 1';
  static const objForm2 = 'obj form - 2';
  static const objForm3 = 'obj form - 3';
  static const stageInfoPr = 'stage info pr';
  static const formCompositionPr = 'form composition pr';
  static const prForm1 = 'pr form - 1';
  static const prForm2 = 'pr form - 2';
  static const prForm3 = 'pr form - 3';
  static const prForm4 = 'pr form - 4';
  static const prForm5 = 'pr form - 5';
  static const prForm51 = 'pr form - 5.1';
  static const prForm6 = 'pr form - 6';
  static const prForm7 = 'pr form - 7';
  static const acknowledging1 = 'Acknowledging-1';
  static const acknowledging2 = 'Acknowledging-2';
  static const stageInfoTest = 'stage info test';
  static const formCompositionTest = 'form composition test';
  static const test = 'test';
}

class KpiSlideRoute<T> extends PageRouteBuilder<T> {
  KpiSlideRoute({required Widget page, super.settings})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1, 0);
          const end = Offset.zero;
          final tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 320),
        reverseTransitionDuration: const Duration(milliseconds: 280),
      );
}

class KpiFadeScaleRoute<T> extends PageRouteBuilder<T> {
  KpiFadeScaleRoute({required Widget page})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1).animate(curved),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 280),
        reverseTransitionDuration: const Duration(milliseconds: 240),
      );
}
