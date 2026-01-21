import '../../../../cubits/cart/cart_cubit.dart';
import '../../../../data/model/product_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductInfoSection extends StatelessWidget {
  final Product product;

  const ProductInfoSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.title ?? '', style: const TextStyle(color: Colors.white)),
        const SizedBox(height: 4),
        Text("\$${product.price?.toStringAsFixed(2) ?? '0.00'}",
            style: const TextStyle(color: Colors.yellow)),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () {
            cartCubit.addToCart(product);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${product.title} added to cart')),
            );
          },
          child: const Icon(Icons.add, color: Colors.green),
        ),
      ],
    );
  }
}
