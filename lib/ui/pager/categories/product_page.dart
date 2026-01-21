import 'package:decoze_app/core/constants/app_radiuses.dart';
import 'package:decoze_app/core/helpers/go.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/extensions/sized_box_extension.dart';
import '../../../../../cubits/product/product_cubit.dart';
import '../../../../../cubits/product/product_state.dart';
import '../../widgets/custom_app_bar.dart';
import '../../../core/constants/app_paddings.dart';
import '../../widgets/custom_button_nav_bar.dart';
import 'product_detail_page.dart';
import 'widgets/product_nav_item_data.dart';
import 'widgets/shimmer.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 25 * 2 - 16) / 2;

    return Scaffold(
      backgroundColor: AppColors.ebony,
      appBar: const CustomAppBar(title: 'Products', showCartIcon: true),
      body: Padding(
        padding: AppPaddings.h24,
        child: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return const ProductShimmer();
            } else if (state is ProductLoaded) {
              final products = state.products;
              return products.isNotEmpty
                  ? SingleChildScrollView(
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 24,
                        children: List.generate(products.length, (i) {
                          final product = products[i];
                          return Container(
                            width: cardWidth,
                            decoration: BoxDecoration(
                              color: AppColors.ebony,
                              borderRadius: AppRadiuses.a10,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12),
                                  ),
                                  child: GestureDetector(
                                    onTap: () {
                                      Go.to(
                                        context,
                                        ProductDetailPage(product: product),
                                      );
                                    },
                                    child: Image.network(
                                      product.thumbnail ?? '',
                                      height: 120,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: AppPaddings.a10,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.title ?? '',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      6.h,
                                      Text(
                                        "\$${product.price?.toStringAsFixed(2) ?? '0.00'}",
                                        style: const TextStyle(
                                          color: AppColors.lemon,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    )
                  : const Center(
                      child: Text(
                        'Məhsul yoxdur',
                        style: TextStyle(color: Colors.white70),
                      ),
                    );
            } else if (state is ProductError) {
              return Center(
                child: Text(
                  'Xəta baş verdi',
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        items: ProductNavItemData.bottomNavItems,
      ),
    );
  }
}
