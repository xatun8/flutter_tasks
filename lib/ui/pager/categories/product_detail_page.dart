import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/extensions/sized_box_extension.dart';
import '../../../cubits/cart/cart_cubit.dart';
import '../../../data/model/product_card_model.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();
    return Scaffold(
      backgroundColor: AppColors.ebony,
      appBar: CustomAppBar(title: product.title),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              product.thumbnail ?? '',
              height: 240,
              fit: BoxFit.cover,
            ),
            24.h,
            Text(
              product.title ?? '',
              style: const TextStyle(color: Colors.white),
            ),
            10.h,
            Text(
              "\$${product.price?.toStringAsFixed(2)}",
              style: const TextStyle(color: Colors.yellow),
            ),
            200.h,
            CustomButton(
              text: "Add to Cart",
              onPressed: () {
                cartCubit.addToCart(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product.title} added to cart')),
                );
              },
            ),
          ],
          
        ),
      ),
      
    );
    
  }
}
