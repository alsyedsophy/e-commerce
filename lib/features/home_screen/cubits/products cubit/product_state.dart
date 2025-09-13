import 'package:e_commerce/features/home_screen/models/product_model.dart';

abstract class ProductsState {}

class ProductsInit extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<ProductModel> products;

  ProductsSuccess({required this.products});
}

class ProductsError extends ProductsState {
  final String error;

  ProductsError({required this.error});
}
