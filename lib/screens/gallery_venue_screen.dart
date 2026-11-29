import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../theme/app_theme.dart';
import '../widgets/poster_gallery.dart';
import '../widgets/screen_header.dart';
import '../widgets/venue_map_viewer.dart';

/// Tab 2: galeri poster dan denah venue.
class GalleryVenueScreen extends StatefulWidget {
  const GalleryVenueScreen({super.key});

  @override
  State<GalleryVenueScreen> createState() => _GalleryVenueScreenState();
}

class _GalleryVenueScreenState extends State<GalleryVenueScreen> {
  int _view = 0; // 0 = galeri, 1 = denah

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ScreenHeader(
          title: 'Galeri & Denah Venue',
          subtitle: 'Jelajahi poster acara dan temukan lokasi setiap kegiatan.',
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment<int>(
                  value: 0,
                  icon: Icon(Icons.photo_library_outlined),
                  label: Text('Galeri Poster'),
                ),
                ButtonSegment<int>(
                  value: 1,
                  icon: Icon(Icons.map_outlined),
                  label: Text('Denah Venue'),
                ),
              ],
              selected: {_view},
              showSelectedIcon: false,
              onSelectionChanged: (selection) {
                setState(() => _view = selection.first);
              },
              style: SegmentedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.wine,
                selectedBackgroundColor: AppColors.coral,
                selectedForegroundColor: Colors.white,
                side: const BorderSide(color: AppColors.pastelPink, width: 1.5),
              ),
            ),
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: _view,
            children: [
              PosterGallery(events: sampleEvents),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: VenueMapViewer(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
