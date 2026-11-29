import 'package:flutter/material.dart';

import '../models/event_item.dart';
import '../theme/app_theme.dart';
import '../utils/event_helpers.dart';
import 'poster_image.dart';

/// Galeri poster 2 kolom. Poster yang ditekan tampil lebih besar di dialog.
class PosterGallery extends StatelessWidget {
  final List<EventItem> events;

  const PosterGallery({super.key, required this.events});

  void _showPoster(BuildContext context, EventItem event) {
    showDialog<void>(
      context: context,
      builder: (context) => _PosterDialog(event: event),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 3 / 4, // rasio poster potret
      ),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return _PosterTile(
          event: event,
          onTap: () => _showPoster(context, event),
        );
      },
    );
  }
}

class _PosterTile extends StatelessWidget {
  final EventItem event;
  final VoidCallback onTap;

  const _PosterTile({required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            PosterImage(url: event.poster),
            // Gradasi gelap di bawah agar teks putih terbaca
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xCC3B2128)],
                  stops: [0.5, 1.0],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.pastelPink,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            // Lapisan InkWell di paling atas supaya efek ripple terlihat
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: onTap),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PosterDialog extends StatelessWidget {
  final EventItem event;

  const _PosterDialog({required this.event});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Dialog(
      backgroundColor: AppColors.cream,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 3 / 4,
                  child: PosterImage(url: event.poster),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton.filled(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                    tooltip: 'Tutup',
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.wine,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _DialogInfo(
                    icon: categoryIcon(event.category),
                    text: event.category,
                  ),
                  const SizedBox(height: 6),
                  _DialogInfo(
                    icon: Icons.calendar_today_outlined,
                    text: '${formatDate(event.date)} • ${event.time}',
                  ),
                  const SizedBox(height: 6),
                  _DialogInfo(
                    icon: Icons.location_on_outlined,
                    text: event.location,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DialogInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppColors.coral),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
