import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/product_card_model.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<Product> _cartItems = [];

  void addToCart(Product product) {
    _cartItems.add(product);
    _emitCart();
  }

  void removeFromCart(Product product) {
    _cartItems.remove(product);
    _emitCart();
  }

  void _emitCart() {
 
    emit(CartSaccesful(cartItems: List.from(_cartItems)));
  }

  int get itemCount => _cartItems.length;
}
