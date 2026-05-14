import 'package:flutter/material.dart';

class GradeHelper {
  static String getGrade(double mark) => mark >= 50 ? 'Pass' : 'Fail';

  static Color getGradeColor(String grade) =>
      grade == 'Pass' ? Colors.green : Colors.red;

  static Color getGradeBgColor(String grade) =>
      grade == 'Pass' ? Colors.green.shade50 : Colors.red.shade50;

  static IconData getGradeIcon(String grade) =>
      grade == 'Pass' ? Icons.check_circle_outline_rounded : Icons.cancel_outlined;
}