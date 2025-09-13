import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce/core/networking/api_endpoints.dart';
import 'package:e_commerce/core/networking/dio_helper.dart';
import 'package:e_commerce/features/home_screen/models/categories_model.dart';
import 'package:e_commerce/features/home_screen/models/product_model.dart';

class HomeRepo {
  DioHelper _dioHelper;
  HomeRepo(this._dioHelper);

  // Products
  Future<Either<String, List<ProductModel>>> getAllProducts() async {
    try {
      final response = await _dioHelper.getResponse(
        endpoint: ApiEndpoints.products,
        query: {},
      );
      if (response.statusCode == 200) {
        List<ProductModel> products = List<ProductModel>.from(
          response.data.map((product) => ProductModel.fromJson(product)),
        ).toList();
        return Right(products);
      }
      return Left(response.toString());
    } catch (e) {
      if (e is DioException) {
        return Left(e.response.toString());
      }
      return Left("Not Found Products");
    }
  }

  // category products
  Future<Either<String, List<ProductModel>>> getCategoryProducts(
    String categoryName,
  ) async {
    try {
      final response = await _dioHelper.getResponse(
        endpoint: "${ApiEndpoints.categoryProduct}/$categoryName",
        query: {},
      );
      if (response.statusCode == 200) {
        List<ProductModel> products = List<ProductModel>.from(
          response.data.map((product) => ProductModel.fromJson(product)),
        ).toList();
        return Right(products);
      }
      return Left(response.toString());
    } catch (e) {
      if (e is DioException) {
        return Left(e.response.toString());
      }
      return Left("Not Found Category Products");
    }
  }

  // categories
  Future<Either<String, Categories>> getCategories() async {
    try {
      final response = await _dioHelper.getResponse(
        endpoint: ApiEndpoints.categories,
        query: {},
      );
      if (response.statusCode == 200) {
        Categories categories = Categories.fromJson(response.data);
        categories.categories.insert(0, "All");
        return Right(categories);
      }
      log(response.toString());
      return Left(response.toString());
    } catch (e) {
      if (e is DioException) {
        log(e.response.toString());
        return Left(e.response.toString());
      }
      return Left("Not Found Categories");
    }
  }
}
