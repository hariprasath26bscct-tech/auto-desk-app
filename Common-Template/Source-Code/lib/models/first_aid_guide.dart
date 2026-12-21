import 'package:material_ui/material_ui.dart';

class FirstAidGuide {
  const FirstAidGuide({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.icon,
    required this.color,
    required this.steps,
    required this.doNot,
    required this.warnings,
  });

  final String id;
  final String title;
  final String subtitle;
  final String summary;
  final IconData icon;
  final Color color;
  final List<String> steps;
  final List<String> doNot;
  final List<String> warnings;
}
