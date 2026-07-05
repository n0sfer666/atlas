import 'package:flutter/widgets.dart';

enum FormFactor { mobile, tablet, desktop }

class Breakpoints {
  const Breakpoints._();

  static const double tablet = 720;
  static const double desktop = 1100;

  static FormFactor fromWidth(double width) {
    if (width >= desktop) return FormFactor.desktop;
    if (width >= tablet) return FormFactor.tablet;
    return FormFactor.mobile;
  }
}

extension FormFactorX on BuildContext {
  FormFactor get formFactor =>
      Breakpoints.fromWidth(MediaQuery.sizeOf(this).width);

  bool get isCompact => formFactor == FormFactor.mobile;
}
