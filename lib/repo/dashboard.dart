import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ecommerce/core/api/api_endpoints.dart';
import 'package:ecommerce/core/api/api_exception.dart';
import 'package:ecommerce/core/api/api_response.dart';
import 'package:ecommerce/core/helper/hive.dart';

class DashboardRepository {
  Future<ApiResponse> productList(int? value) async {
    final String url = ApiEndpoints.baseUrl + ApiEndpoints.productlist;

    print(url);
    print('the api is called here');

    print(url);
    var token = await HiveService().retrieveValue('access_token');

    // final token = await readStringData('accessToken');

    print('token is ${token}');

    try {
      final response = await Dio().get(
        url,
        options: Options(
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 15),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
        queryParameters: {'categoryId': value},
      );

      print('the response is');
      print(response.data);
      print(response.statusMessage);
      print(response.statusCode);

      return ApiResponse.completed(response.data);
    } catch (e) {
      print('the error is');
      print(e);

      final failure = AppException.filterFailures(e);
      return ApiResponse.error(failure);
    }
  }

  Future<ApiResponse> categoryList() async {
    final String url = ApiEndpoints.baseUrl + ApiEndpoints.categorylist;

    print(url);
    print('the api is called here');

    print(url);
    var token = await HiveService().retrieveValue('access_token');

  

    print('token is ${token}');

    try {
      final response = await Dio().get(
        url,
        options: Options(
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 15),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      print('the response is');
      print(response.data);
      print(response.statusMessage);
      print(response.statusCode);

      return ApiResponse.completed(response.data);
    } catch (e) {
      print('the error is');
      print(e);

      final failure = AppException.filterFailures(e);
      return ApiResponse.error(failure);
    }
  }
}
