import 'package:decoze_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductImageSection extends StatelessWidget {
  final String imageUrl;
  final VoidCallback onTap;

  const ProductImageSection({super.key, required this.imageUrl, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
        child: Image.network(
          imageUrl,
          height: 144,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => SvgPicture.asset(AppAssets.photo),
        ),
      ),
    );
  }
}
