import 'package:flutter/material.dart';

import '../../../../data/model/product_card_model.dart';
import 'product_image_section.dart';
import 'product_info_section.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductImageSection(imageUrl: product.thumbnail ?? '', onTap: onTap),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ProductInfoSection(product: product),
          ),
        ],
      ),
    );
  }
}
