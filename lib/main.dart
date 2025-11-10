import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'cubits/cart/cart_cubit.dart';
import 'cubits/product/product_cubit.dart';
import 'data/service/product_service.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ProductCubit(ProductService())..fetchProducts(),
        ),
        BlocProvider(create: (_) => CartCubit()),
      ],
      child: DevicePreview(enabled: true, builder: (context) => const MyApp()),
    ),
  );
}
