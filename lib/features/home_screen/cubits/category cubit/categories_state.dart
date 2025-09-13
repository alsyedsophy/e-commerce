import 'package:e_commerce/features/home_screen/models/categories_model.dart';

abstract class CategoriesState {}

class CateroriesInit extends CategoriesState {}

class CateroriesLoading extends CategoriesState {}

class CateroriesSuccess extends CategoriesState {
  final Categories categories;

  CateroriesSuccess({required this.categories});
}

class CateroriesError extends CategoriesState {
  final String error;

  CateroriesError({required this.error});
}
