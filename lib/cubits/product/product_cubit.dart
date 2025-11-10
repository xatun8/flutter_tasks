import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/service/product_service.dart';
import 'product_state.dart';


class ProductCubit extends Cubit<ProductState> {
  final ProductService service;

  ProductCubit(this.service) : super(ProductInitial());

  Future<void> fetchProducts() async {
    try {
      emit(ProductLoading());
      final products = await service.fetchProducts(); 
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError('Xəta baş verdi'));
    }
  }
}
