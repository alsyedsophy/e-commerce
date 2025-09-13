import 'package:e_commerce/core/utils/service_locator.dart';
import 'package:e_commerce/features/cart/cubit/cart_state.dart';
import 'package:e_commerce/features/cart/repo/cart_repo.dart';
import 'package:e_commerce/features/home_screen/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInit());

  Future<void> getCart() async {
    emit(CartLoading());
    await sl<CartRepo>().getCart().then((value) {
      value.fold(
        (error) {
          emit(ErrorGetingCart(error: error));
        },
        (cart) {
          emit(SuccessGetingCart(cartsModel: cart));
        },
      );
    });
  }

  Future<void> addToCart(ProductModel product, int quantity) async {
    emit(CartLoading());
    await sl<CartRepo>().addToCart(product, quantity).then((value) {
      value.fold(
        (error) {
          emit(ErrorAddingCart(error: error));
        },
        (cart) {
          emit(SuccessAddingCart(cartModel: cart));
        },
      );
    });
  }
}
