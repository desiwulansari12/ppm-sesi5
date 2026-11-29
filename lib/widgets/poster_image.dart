import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Gambar poster dari internet. Ukurannya mengikuti widget induknya.
class PosterImage extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const PosterImage({super.key, required this.url, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const _PosterPlaceholder(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppColors.coral,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return const _PosterPlaceholder(
          child: Icon(
            Icons.image_not_supported_outlined,
            color: AppColors.wine,
            size: 32,
          ),
        );
      },
    );
  }
}

class _PosterPlaceholder extends StatelessWidget {
  final Widget child;

  const _PosterPlaceholder({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.pastelPink, Color(0xFFFFB8C8)],
        ),
      ),
      child: child,
    );
  }
}
