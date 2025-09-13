import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce/core/networking/api_endpoints.dart';
import 'package:e_commerce/core/networking/dio_helper.dart';
import 'package:e_commerce/features/cart/model/cart_model.dart';
import 'package:e_commerce/features/home_screen/models/product_model.dart';

class CartRepo {
  final DioHelper _dioHelper;
  CartRepo(this._dioHelper);

  Future<Either<String, CartModel>> getCart() async {
    try {
      final response = await _dioHelper.getResponse(
        endpoint: ApiEndpoints.carts + "/user/2",
        query: {},
      );
      log("Response status: ${response.statusCode}");
      log("Response data: ${response.data}");
      if (response.statusCode == 200) {
        final cartJson = (response.data as List).first;
        CartModel cartModel = CartModel.fromJson(cartJson);
        return Right(cartModel);
      }
      return Left(response.toString());
    } catch (e) {
      if (e is DioException) {
        return Left(e.response.toString());
      }
      return Left("Not Product in Cart");
    }
  }

  Future<Either<String, CartModel>> addToCart(
    ProductModel product,
    int quantity,
  ) async {
    try {
      final response = await _dioHelper.putRequest(
        endpoint: ApiEndpoints.carts + "/3",
        data: {
          'userId': 2,
          'date': DateTime.now().toIso8601String(),
          'products': [
            {'productId': product.id, 'quantity': quantity},
          ],
        },
      );
      log("message : not error to await");

      if (response.statusCode == 200) {
        CartModel cartModel = CartModel.fromJson(response.data);
        log("message : not error to cart model");
        return Right(cartModel);
      }
      log("message : error to cart model");
      return Left(response.toString());
    } catch (e) {
      if (e is DioException) {
        return Left(e.response.toString());
      }
      return Left("Not Product in Cart");
    }
  }
}
