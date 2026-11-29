import 'package:flutter/material.dart';

import '../models/event_item.dart';
import '../theme/app_theme.dart';
import '../utils/event_helpers.dart';
import 'poster_image.dart';

/// Card seminar yang bisa ditekan (InkWell).
class EventCard extends StatelessWidget {
  final EventItem event;
  final VoidCallback onTap;

  const EventCard({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final infoStyle = textTheme.bodySmall?.copyWith(
      color: AppColors.ink,
      fontWeight: FontWeight.w600,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poster + badge kategori + badge ketersediaan tiket
              SizedBox(
                height: 150,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PosterImage(url: event.poster),
                    Positioned(
                      left: 12,
                      top: 12,
                      child: _CategoryChip(category: event.category),
                    ),
                    Positioned(
                      right: 12,
                      top: 12,
                      child: _AvailabilityBadge(event: event),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Tanggal dan jam
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 15,
                          color: AppColors.coral,
                        ),
                        const SizedBox(width: 6),
                        Text(formatDate(event.date), style: infoStyle),
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.schedule,
                          size: 15,
                          color: AppColors.coral,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            event.time,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: infoStyle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    _InfoRow(
                      icon: Icons.location_on_outlined,
                      text: event.location,
                      style: infoStyle,
                    ),
                    const SizedBox(height: 6),
                    _InfoRow(
                      icon: Icons.person_outline,
                      text: event.speaker,
                      style: infoStyle,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      event.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.muted,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Lihat detail',
                            style: TextStyle(
                              color: AppColors.coral,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                            color: AppColors.coral,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final TextStyle? style;

  const _InfoRow({required this.icon, required this.text, this.style});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.coral),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String category;

  const _CategoryChip({required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(categoryIcon(category), size: 14, color: AppColors.coral),
          const SizedBox(width: 4),
          Text(
            category,
            style: const TextStyle(
              color: AppColors.wine,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  final EventItem event;

  const _AvailabilityBadge({required this.event});

  @override
  Widget build(BuildContext context) {
    final String label;
    final Color background;
    final Color foreground;

    if (!event.isAvailable) {
      label = 'Tiket habis';
      background = AppColors.wine;
      foreground = Colors.white;
    } else if (event.availableTickets <= 15) {
      label = 'Sisa ${event.availableTickets} tiket';
      background = const Color(0xFFFFF1D6);
      foreground = const Color(0xFF9A5B00);
    } else {
      label = 'Tiket tersedia';
      background = const Color(0xFFE2F6EA);
      foreground = const Color(0xFF1F7A4D);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
