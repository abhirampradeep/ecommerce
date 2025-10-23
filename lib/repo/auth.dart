import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ecommerce/core/api/api_endpoints.dart';
import 'package:ecommerce/core/api/api_exception.dart';
import 'package:ecommerce/core/api/api_response.dart';

class AuthRepository {
  Future<ApiResponse> login(String email, String password) async {
    final String url = ApiEndpoints.baseUrl + ApiEndpoints.login;
    print('the mobile number is:$email');
    print(url);
    print('the api is called here');

    print(url);

    try {
      final response = await Dio().post(
        url,
        options: Options(
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 15),
          headers: {'Content-Type': 'application/json'},
        ),
        data: jsonEncode({'email': email, 'password': password}),
      );

      print('the response is');
      print(response.data);
      print(response.statusMessage);
      print(response.statusCode);

      return ApiResponse.completed(
        response.data,
        statusCode: response.statusCode,
      );
    } catch (e) {
      print('the error is');
      print(e);

      final failure = AppException.filterFailures(e);
      return ApiResponse.error(failure, statusCode: failure.statusCode);
    }
  }

  // Future<ApiResponse> VerifyOtp(String otp,String mobile) async {
  //   final String url = ApiEndpoints.baseUrl + ApiEndpoints.verifyotp;

  //   int otpcame = int.parse(otp);
  //   print('the mobile otp is:$otp');
  //   print(url);
  //   print('the api is called here');

  //   print(url);

  //   try {
  //     final response = await Dio().post(
  //       url,
  //       options: Options(
  //         receiveTimeout: const Duration(seconds: 15),
  //         sendTimeout: const Duration(seconds: 15),
  //         headers: {'Content-Type': 'application/json'},
  //       ),
  //       data: jsonEncode({'phoneNumber': mobile, 'otp': otpcame}),
  //     );

  //     print('the response is');
  //     print(response.data);
  //     print(response.statusMessage);
  //     print(response.statusCode);

  //     return ApiResponse.completed(response.data);
  //   } catch (e) {
  //     print('the error is');
  //     print(e);

  //     final failure = AppException.filterFailures(e);
  //     return ApiResponse.error(failure);
  //   }
  // }
}
