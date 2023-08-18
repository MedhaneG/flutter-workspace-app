import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF6366F1);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);
  static const info = Color(0xFF3B82F6);

  static const priorityLow = Color(0xFF94A3B8);
  static const priorityMedium = Color(0xFF3B82F6);
  static const priorityHigh = Color(0xFFF97316);
  static const priorityUrgent = Color(0xFFEF4444);

  static Color priorityColor(int index) {
    switch (index) {
      case 0: return priorityLow;
      case 1: return priorityMedium;
      case 2: return priorityHigh;
      case 3: return priorityUrgent;
      default: return priorityMedium;
    }
  }
}

