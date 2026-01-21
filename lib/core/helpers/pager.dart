import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../ui/pager/categories/product_page.dart';
import '../../cubits/product/product_cubit.dart';
import '../../data/service/product_service.dart';

class Pager {
  Pager._();

  static final Widget product = BlocProvider(
    create: (_) => ProductCubit(ProductService())..fetchProducts(),
    child: ProductPage(),
  );
}
