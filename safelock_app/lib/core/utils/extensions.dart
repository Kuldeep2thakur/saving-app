// lib/core/utils/extensions.dart
import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';

extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}

extension WidgetExtensions on Widget {
  Widget get expanded => Expanded(child: this);

  Widget paddingAll(double value) =>
      Padding(padding: EdgeInsets.all(value), child: this);

  Widget paddingHorizontal(double value) =>
      Padding(padding: EdgeInsets.symmetric(horizontal: value), child: this);

  Widget paddingVertical(double value) =>
      Padding(padding: EdgeInsets.symmetric(vertical: value), child: this);

  Widget paddingOnly({
    double left = 0,
    double right = 0,
    double top = 0,
    double bottom = 0,
  }) =>
      Padding(
        padding:
            EdgeInsets.only(left: left, right: right, top: top, bottom: bottom),
        child: this,
      );

  Widget get screenPadding =>
      Padding(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding), child: this);
}

extension DoubleExtensions on double {
  /// Create SizedBox height
  Widget get verticalSpace => SizedBox(height: this);

  /// Create SizedBox width
  Widget get horizontalSpace => SizedBox(width: this);
}

extension IntExtensions on int {
  Widget get verticalSpace => SizedBox(height: toDouble());
  Widget get horizontalSpace => SizedBox(width: toDouble());
}

extension ColorExtensions on Color {
  Color withValues({double? alpha}) =>
      withOpacity(alpha ?? opacity);
}
