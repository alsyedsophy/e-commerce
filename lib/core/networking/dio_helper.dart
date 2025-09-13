// import 'dart:developer';

// import 'package:dio/dio.dart';
// import 'package:e_commerce/core/networking/api_endpoints.dart';
// import 'package:pretty_dio_logger/pretty_dio_logger.dart';

// class DioHelper {
//   static Dio? dio;

//   static initDio() {
//     dio ??= Dio(
//       BaseOptions(
//         baseUrl: ApiEndpoints.baseUrl,
//         receiveDataWhenStatusError: true,
//       ),
//     );

//     dio!.interceptors.add(PrettyDioLogger());
//   }

//   static getRequest({
//     required String endPoint,
//     required Map<String, dynamic> query,
//   }) async {
//     try {
//       Response response = await dio!.get(endPoint, queryParameters: query);

//       return response;
//     } catch (e) {
//       log(e.toString());
//     }
//   }

//   static postRequest({
//     required String endPoint,
//     required Map<String, dynamic> data,
//   }) async {
//     try {
//       Response response = await dio!.post(endPoint, data: data);

//       return response;
//     } catch (e) {
//       log(e.toString());
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:e_commerce/core/networking/api_endpoints.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  Dio? dio;

  DioHelper() {
    dio ??= Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
    dio!.interceptors.add(PrettyDioLogger());
  }

  Future getResponse({
    required String endpoint,
    required Map<String, dynamic> query,
  }) async {
    try {
      final response = await dio!.get(endpoint, queryParameters: query);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future postRequest({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio!.post(endpoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future putRequest({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio!.put(endpoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
