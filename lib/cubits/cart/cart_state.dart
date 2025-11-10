import '../../data/model/product_card_model.dart';

abstract class CartState {}
class CartInitial extends CartState {}
class CartSaccesful extends CartState {
  final List<Product> cartItems;
 
  CartSaccesful({required this.cartItems,});
}
