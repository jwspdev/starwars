import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Network image with disk caching, a loading placeholder, a local fallback
/// asset, and decoding sized to the space it is shown in.
class StarWarsImage extends StatelessWidget {
  final String? url;
  final String fallbackAsset;
  final BoxFit? fit;
  final double? width;
  final double? height;
  final Alignment alignment;
  final double fallbackScale;

  const StarWarsImage({
    super.key,
    required this.url,
    this.fallbackAsset = 'assets/images/no_image.jpg',
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.alignment = Alignment.center,
    this.fallbackScale = 1.0,
  });

  Widget _fallback() => Image.asset(
    fallbackAsset,
    scale: fallbackScale,
    fit: fit,
    width: width,
    height: height,
    alignment: alignment,
  );

  @override
  Widget build(BuildContext context) {
    final imageUrl = url;
    if (imageUrl == null || imageUrl.isEmpty) return _fallback();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Decode at display size instead of full resolution to save memory.
        final dpr = MediaQuery.devicePixelRatioOf(context);
        final cacheWidth = constraints.maxWidth.isFinite
            ? (constraints.maxWidth * dpr).round()
            : null;

        return CachedNetworkImage(
          imageUrl: imageUrl,
          fit: fit,
          width: width,
          height: height,
          alignment: alignment,
          memCacheWidth: cacheWidth,
          fadeInDuration: const Duration(milliseconds: 200),
          placeholder: (_, __) => const ColoredBox(
            color: Colors.black26,
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
          errorWidget: (_, __, ___) => _fallback(),
        );
      },
    );
  }
}
