import 'package:e_commerce/features/cart/model/cart_model.dart';

abstract class CartState {}

class CartInit extends CartState {}

class CartLoading extends CartState {}

class SuccessGetingCart extends CartState {
  final CartModel cartsModel;

  SuccessGetingCart({required this.cartsModel});
}

class ErrorGetingCart extends CartState {
  final String error;

  ErrorGetingCart({required this.error});
}

class AddingCart extends CartState {}

class SuccessAddingCart extends CartState {
  final CartModel cartModel;

  SuccessAddingCart({required this.cartModel});
}

class ErrorAddingCart extends CartState {
  final String error;

  ErrorAddingCart({required this.error});
}
