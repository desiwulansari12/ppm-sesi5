import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Data satu area pada denah venue.
class _VenueZone {
  final String name;
  final String description;
  final IconData icon;
  final Color fill;
  final Color textColor;
  final double left;
  final double top;
  final double width;
  final double height;

  const _VenueZone({
    required this.name,
    required this.description,
    required this.icon,
    required this.fill,
    required this.textColor,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });
}

const double _canvasWidth = 400;
const double _canvasHeight = 520;

const List<_VenueZone> _zones = [
  _VenueZone(
    name: 'Main Stage',
    description: 'Panggung utama untuk sesi seminar, keynote, dan tanya jawab.',
    icon: Icons.mic,
    fill: AppColors.coral,
    textColor: Colors.white,
    left: 60,
    top: 16,
    width: 280,
    height: 100,
  ),
  _VenueZone(
    name: 'Workshop Room',
    description: 'Ruang praktik untuk workshop. Bawa laptop dan charger kamu.',
    icon: Icons.computer,
    fill: Color(0xFFFFC2D1),
    textColor: AppColors.wine,
    left: 16,
    top: 240,
    width: 130,
    height: 110,
  ),
  _VenueZone(
    name: 'Exhibition Area',
    description: 'Area pameran produk, booth komunitas, dan demo teknologi.',
    icon: Icons.storefront,
    fill: Color(0xFFFFE0C7),
    textColor: AppColors.wine,
    left: 254,
    top: 240,
    width: 130,
    height: 110,
  ),
  _VenueZone(
    name: 'Rest Area',
    description:
        'Tempat istirahat, minum, dan mengobrol dengan sesama peserta.',
    icon: Icons.local_cafe,
    fill: Color(0xFFDDF3E4),
    textColor: Color(0xFF1F6B45),
    left: 16,
    top: 372,
    width: 130,
    height: 80,
  ),
  _VenueZone(
    name: 'Registration Desk',
    description:
        'Lapor kehadiran, tunjukkan kode tiket, dan ambil seminar kit.',
    icon: Icons.how_to_reg,
    fill: Color(0xFFF5DDF2),
    textColor: AppColors.wine,
    left: 254,
    top: 372,
    width: 130,
    height: 80,
  ),
  _VenueZone(
    name: 'Entrance',
    description: 'Pintu masuk utama peserta menuju Registration Desk.',
    icon: Icons.login,
    fill: AppColors.wine,
    textColor: Colors.white,
    left: 60,
    top: 470,
    width: 130,
    height: 38,
  ),
  _VenueZone(
    name: 'Exit',
    description: 'Pintu keluar peserta setelah acara selesai.',
    icon: Icons.logout,
    fill: AppColors.wine,
    textColor: Colors.white,
    left: 210,
    top: 470,
    width: 130,
    height: 38,
  ),
];

/// Denah venue yang bisa di-zoom (pinch) dan digeser (drag).
class VenueMapViewer extends StatefulWidget {
  const VenueMapViewer({super.key});

  @override
  State<VenueMapViewer> createState() => _VenueMapViewerState();
}

class _VenueMapViewerState extends State<VenueMapViewer> {
  static const double _minScale = 0.8;
  static const double _maxScale = 4.0;

  final TransformationController _controller = TransformationController();
  Size _viewSize = Size.zero;
  _VenueZone? _selected;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Zoom lewat tombol, berpusat di tengah area denah.
  void _zoomBy(double factor) {
    final current = _controller.value.getMaxScaleOnAxis();
    final target = (current * factor).clamp(_minScale, _maxScale).toDouble();
    final applied = target / current;
    final cx = _viewSize.width / 2;
    final cy = _viewSize.height / 2;

    _controller.value =
        Matrix4.translationValues(cx, cy, 0) *
        Matrix4.diagonal3Values(applied, applied, 1) *
        Matrix4.translationValues(-cx, -cy, 0) *
        _controller.value;
  }

  void _resetView() {
    _controller.value = Matrix4.identity();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEEF2),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.pastelPink, width: 2),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                _viewSize = Size(constraints.maxWidth, constraints.maxHeight);
                return Stack(
                  children: [
                    InteractiveViewer(
                      transformationController: _controller,
                      minScale: _minScale,
                      maxScale: _maxScale,
                      boundaryMargin: const EdgeInsets.all(60),
                      child: Center(
                        child: FittedBox(
                          child: SizedBox(
                            width: _canvasWidth,
                            height: _canvasHeight,
                            child: _buildPlan(),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Column(
                        children: [
                          _MapButton(
                            icon: Icons.add,
                            tooltip: 'Perbesar',
                            onPressed: () => _zoomBy(1.4),
                          ),
                          const SizedBox(height: 8),
                          _MapButton(
                            icon: Icons.remove,
                            tooltip: 'Perkecil',
                            onPressed: () => _zoomBy(1 / 1.4),
                          ),
                          const SizedBox(height: 8),
                          _MapButton(
                            icon: Icons.zoom_out_map,
                            tooltip: 'Reset tampilan',
                            onPressed: _resetView,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        _buildInfoCard(context),
      ],
    );
  }

  /// Isi denah: koridor, area duduk, lalu semua area.
  Widget _buildPlan() {
    return Stack(
      children: [
        // Koridor tengah
        Positioned(
          left: 150,
          top: 236,
          width: 100,
          height: 224,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0x80FFFFFF),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        // Area duduk (hiasan, tidak bisa ditekan)
        Positioned(
          left: 70,
          top: 130,
          width: 260,
          height: 90,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE3EA),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              'Area Duduk Peserta',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        for (final zone in _zones) _buildZone(zone),
      ],
    );
  }

  Widget _buildZone(_VenueZone zone) {
    final isSelected = _selected == zone;
    final isCompact = zone.height < 50;

    final icon = Icon(
      zone.icon,
      color: zone.textColor,
      size: isCompact ? 18 : 26,
    );
    final label = Text(
      zone.name,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: zone.textColor,
        fontSize: 12,
        fontWeight: FontWeight.w800,
      ),
    );

    return Positioned(
      left: zone.left,
      top: zone.top,
      width: zone.width,
      height: zone.height,
      child: GestureDetector(
        onTap: () => setState(() => _selected = isSelected ? null : zone),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: zone.fill,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.ink : Colors.white,
              width: isSelected ? 3 : 2,
            ),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: isCompact
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [icon, const SizedBox(width: 6), label],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [icon, const SizedBox(height: 4), label],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final zone = _selected;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: zone == null
          ? Row(
              children: [
                const Icon(Icons.touch_app_outlined, color: AppColors.coral),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Ketuk area pada denah untuk melihat informasinya. '
                    'Cubit dua jari untuk zoom, geser untuk memindahkan denah.',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.muted,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            )
          : Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: zone.fill,
                  child: Icon(zone.icon, color: zone.textColor, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        zone.name,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        zone.description,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.muted,
                          height: 1.4,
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

class _MapButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _MapButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      icon: Icon(icon),
      tooltip: tooltip,
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.coral,
        fixedSize: const Size(40, 40),
      ),
    );
  }
}
