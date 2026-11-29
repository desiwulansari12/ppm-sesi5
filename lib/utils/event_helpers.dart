import 'package:flutter/material.dart';

const List<String> _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

/// Mengubah DateTime menjadi teks, contoh: 12 Des 2026.
String formatDate(DateTime date) {
  return '${date.day} ${_monthNames[date.month - 1]} ${date.year}';
}

/// Ikon untuk setiap kategori seminar.
IconData categoryIcon(String category) {
  switch (category) {
    case 'AI':
      return Icons.auto_awesome;
    case 'Mobile':
      return Icons.phone_android;
    case 'IoT':
      return Icons.sensors;
    case 'Cybersecurity':
      return Icons.shield_outlined;
    default:
      return Icons.apps_rounded;
  }
}
