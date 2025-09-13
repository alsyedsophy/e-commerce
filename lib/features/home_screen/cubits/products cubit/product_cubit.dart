import 'package:e_commerce/core/utils/service_locator.dart';
import 'package:e_commerce/features/home_screen/cubits/products%20cubit/product_state.dart';
import 'package:e_commerce/features/home_screen/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCubit extends Cubit<ProductsState> {
  ProductCubit() : super(ProductsInit());

  // all products
  Future<void> getAllProducts() async {
    emit(ProductsLoading());
    await sl<HomeRepo>().getAllProducts().then((value) {
      value.fold(
        (error) {
          emit(ProductsError(error: error));
        },
        (products) {
          emit(ProductsSuccess(products: products));
        },
      );
    });
  }

  // products of category
  Future<void> getCategoryProducts(String categoryName) async {
    emit(ProductsLoading());
    await sl<HomeRepo>().getCategoryProducts(categoryName).then((value) {
      value.fold(
        (error) {
          emit(ProductsError(error: error));
        },
        (products) {
          emit(ProductsSuccess(products: products));
        },
      );
    });
  }
}
