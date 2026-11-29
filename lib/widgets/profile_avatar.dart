import 'package:flutter/material.dart';

/// Minimalist black-and-white profile avatar.
/// Loads [imageAsset] if available, otherwise renders a crisp monochrome monogram.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.imageAsset,
    required this.initials,
    this.size = 76,
  });

  final String imageAsset;
  final String initials;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.surfaceContainerLow,
        border: Border.all(color: colors.onSurface, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        imageAsset,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Center(
          child: Text(
            initials,
            style: TextStyle(
              fontSize: size * 0.28,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
