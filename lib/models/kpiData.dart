import 'package:flutter/material.dart';

class KpiData {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? percentage; // Optionnel : pour afficher +12% par exemple

  KpiData({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.percentage,
  });
}