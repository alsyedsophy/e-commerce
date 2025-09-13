import 'package:e_commerce/core/utils/service_locator.dart';
import 'package:e_commerce/features/home_screen/cubits/category%20cubit/categories_state.dart';
import 'package:e_commerce/features/home_screen/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CateroriesInit());

  Future getCategories() async {
    emit(CateroriesLoading());
    await sl<HomeRepo>().getCategories().then((value) {
      value.fold(
        (error) {
          emit(CateroriesError(error: error));
        },
        (categories) {
          emit(CateroriesSuccess(categories: categories));
        },
      );
    });
  }
}
