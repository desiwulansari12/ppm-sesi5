import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/event_item.dart';
import '../theme/app_theme.dart';
import '../utils/event_helpers.dart';
import '../widgets/event_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/poster_image.dart';
import '../widgets/screen_header.dart';

/// Tab 1: daftar seminar & workshop dengan filter kategori.
class HomeEventsScreen extends StatefulWidget {
  final List<EventItem> events;

  /// Dipanggil ketika tombol "Daftar Seminar" ditekan.
  final ValueChanged<EventItem> onRegister;

  const HomeEventsScreen({
    super.key,
    required this.events,
    required this.onRegister,
  });

  @override
  State<HomeEventsScreen> createState() => _HomeEventsScreenState();
}

class _HomeEventsScreenState extends State<HomeEventsScreen> {
  String _selectedCategory = allCategoriesLabel;

  List<EventItem> get _filteredEvents {
    if (_selectedCategory == allCategoriesLabel) return widget.events;
    return widget.events
        .where((event) => event.category == _selectedCategory)
        .toList();
  }

  Future<void> _openFilterSheet() async {
    final result = await showFilterBottomSheet(
      context: context,
      events: widget.events,
      selected: _selectedCategory,
    );
    if (result != null) {
      setState(() => _selectedCategory = result);
    }
  }

  void _showDetail(EventItem event) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => _EventDetailSheet(
        event: event,
        onRegister: () {
          Navigator.pop(sheetContext);
          widget.onRegister(event);
        },
      ),
    );
  }

  Widget _buildChip(String category) {
    final isSelected = category == _selectedCategory;
    return ChoiceChip(
      avatar: Icon(
        category == allCategoriesLabel
            ? Icons.apps_rounded
            : categoryIcon(category),
        size: 18,
        color: isSelected ? Colors.white : AppColors.wine,
      ),
      label: Text(category),
      selected: isSelected,
      showCheckmark: false,
      selectedColor: AppColors.coral,
      backgroundColor: Colors.white,
      side: BorderSide(
        color: isSelected ? AppColors.coral : AppColors.pastelPink,
        width: 1.5,
      ),
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.ink,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => setState(() => _selectedCategory = category),
    );
  }

  @override
  Widget build(BuildContext context) {
    final events = _filteredEvents;
    final options = [allCategoriesLabel, ...eventCategories];

    return Column(
      children: [
        const ScreenHeader(
          title: 'Seminar & Workshop',
          subtitle: 'Temukan seminar dan workshop terbaik untuk mengembangkan skill dan relasimu.',
        ),
        // Filter kategori (chip yang bisa digeser ke samping)
        SizedBox(
          height: 52,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: options.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) =>
                Center(child: _buildChip(options[index])),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 12, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${events.length} seminar ditemukan',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: _openFilterSheet,
                icon: const Icon(Icons.tune_rounded, size: 18),
                label: const Text('Filter'),
                style: TextButton.styleFrom(foregroundColor: AppColors.coral),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              return EventCard(event: event, onTap: () => _showDetail(event));
            },
          ),
        ),
      ],
    );
  }
}

/// Isi bottom sheet detail seminar.
class _EventDetailSheet extends StatelessWidget {
  final EventItem event;
  final VoidCallback onRegister;

  const _EventDetailSheet({required this.event, required this.onRegister});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: AspectRatio(
                      aspectRatio: 16 / 10,
                      child: PosterImage(url: event.poster),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _Tag(
                        icon: categoryIcon(event.category),
                        label: event.category,
                        background: AppColors.pastelPink,
                        foreground: AppColors.wine,
                      ),
                      _Tag(
                        icon: Icons.confirmation_number_outlined,
                        label: event.isAvailable
                            ? 'Sisa ${event.availableTickets} tiket'
                            : 'Tiket habis',
                        background: event.isAvailable
                            ? const Color(0xFFE2F6EA)
                            : AppColors.wine,
                        foreground: event.isAvailable
                            ? const Color(0xFF1F7A4D)
                            : Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    event.title,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 18),
                  _DetailRow(
                    icon: Icons.calendar_today_outlined,
                    label: 'Tanggal',
                    value: formatDate(event.date),
                  ),
                  _DetailRow(
                    icon: Icons.schedule,
                    label: 'Jam',
                    value: event.time,
                  ),
                  _DetailRow(
                    icon: Icons.location_on_outlined,
                    label: 'Lokasi',
                    value: event.location,
                  ),
                  _DetailRow(
                    icon: Icons.person_outline,
                    label: 'Pembicara',
                    value: event.speaker,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tentang seminar',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    event.description,
                    style: textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: event.isAvailable ? onRegister : null,
                icon: const Icon(Icons.how_to_reg),
                label: Text(
                  event.isAvailable ? 'Daftar Seminar' : 'Tiket Habis',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  const _Tag({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foreground),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: foreground,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEEF2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: AppColors.coral),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
                ),
                Text(
                  value,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
