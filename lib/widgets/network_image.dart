import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class NetImage extends StatelessWidget {
  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const NetImage(
    this.url, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final img =
        (url == null || url!.isEmpty)
            ? Container(
              color: Colors.black12,
              child: const Center(child: Icon(Icons.image, size: 40)),
            )
            : CachedNetworkImage(
              imageUrl: url!,
              width: width,
              height: height,
              fit: fit,
              placeholder:
                  (c, s) => Container(
                    width: width,
                    height: height,
                    color: Colors.black12,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              errorWidget:
                  (c, s, e) => Container(
                    width: width,
                    height: height,
                    color: Colors.black12,
                    child: const Icon(Icons.broken_image),
                  ),
            );
    return borderRadius == null
        ? img
        : ClipRRect(borderRadius: borderRadius!, child: img);
  }
}
