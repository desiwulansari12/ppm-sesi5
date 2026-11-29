import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/event_item.dart';
import '../theme/app_theme.dart';
import '../utils/event_helpers.dart';

/// Label untuk pilihan "lihat semua kategori".
const String allCategoriesLabel = 'Semua';

/// Menampilkan bottom sheet filter. Hasilnya adalah kategori yang dipilih
/// (atau [allCategoriesLabel]). Hasil null berarti sheet ditutup tanpa memilih.
Future<String?> showFilterBottomSheet({
  required BuildContext context,
  required List<EventItem> events,
  required String selected,
}) {
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) => _FilterSheet(events: events, selected: selected),
  );
}

class _FilterSheet extends StatelessWidget {
  final List<EventItem> events;
  final String selected;

  const _FilterSheet({required this.events, required this.selected});

  int _countFor(String category) {
    if (category == allCategoriesLabel) return events.length;
    return events.where((e) => e.category == category).length;
  }

  @override
  Widget build(BuildContext context) {
    final options = [allCategoriesLabel, ...eventCategories];
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter Kategori',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Pilih kategori untuk menyaring daftar seminar.',
              style: textTheme.bodyMedium?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final category in options)
                  _buildChip(context, category, category == selected),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(BuildContext context, String category, bool isSelected) {
    return ChoiceChip(
      avatar: Icon(
        category == allCategoriesLabel
            ? Icons.apps_rounded
            : categoryIcon(category),
        size: 18,
        color: isSelected ? Colors.white : AppColors.wine,
      ),
      label: Text('$category (${_countFor(category)})'),
      selected: isSelected,
      showCheckmark: false,
      selectedColor: AppColors.coral,
      backgroundColor: Colors.white,
      side: BorderSide(
        color: isSelected ? AppColors.coral : AppColors.pastelPink,
        width: 1.5,
      ),
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.ink,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => Navigator.pop(context, category),
    );
  }
}
