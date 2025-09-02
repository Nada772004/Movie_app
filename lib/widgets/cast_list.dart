import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/cast.dart';
import 'network_image.dart';

class CastList extends StatelessWidget {
  final List<Cast> cast;
  const CastList({super.key, required this.cast});

  @override
  Widget build(BuildContext context) {
    if (cast.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text('Cast', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 180,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemBuilder: (c, i) {
              final p = cast[i];
              final avatar = p.profilePath != null ? '${AppConstants.imageBaseUrlW500}${p.profilePath}' : null;
              return SizedBox(
                width: 110,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: NetImage(avatar, fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
                    const SizedBox(height: 4),
                    Text(p.character ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              );
            },
            separatorBuilder: (c, i) => const SizedBox(width: 12),
            itemCount: cast.length.clamp(0, 20),
          ),
        ),
      ],
    );
  }
}