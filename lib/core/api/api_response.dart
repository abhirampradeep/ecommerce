// import 'package:ecommerce/core/helper/enums.dart';

// import 'api_exception.dart';

// /// Represents the response from an API call.
// class ApiResponse<T> {
//   final T? data;
//   final MainFailure? failure;
//   final ResponseState state;

//   /// Constructs an [ApiResponse] object.
//   ///
//   /// [state] represents the state of the API response.
//   /// [data] contains the response data.
//   /// [failure] contains the failure information if the API call failed.
//   ApiResponse({
//     required this.data,
//     required this.failure,
//     this.state = ResponseState.initial,
//   });

//   /// Constructs an initial [ApiResponse] object.
//   factory ApiResponse.initial() {
//     return ApiResponse(state: ResponseState.initial, data: null, failure: null);
//   }

//   /// Constructs a loading [ApiResponse] object.
//   factory ApiResponse.loading() {
//     return ApiResponse(state: ResponseState.loading, data: null, failure: null);
//   }

//   /// Constructs a completed [ApiResponse] object.
//   ///
//   /// [data] contains the response data.
//   factory ApiResponse.completed(T data) {
//     return ApiResponse(
//       state: ResponseState.completed,
//       data: data,
//       failure: null,
//     );
//   }

//   /// Constructs an error [ApiResponse] object.
//   ///
//   /// [failure] contains the failure information.
//   factory ApiResponse.error(MainFailure failure) {
//     return ApiResponse(
//       state: ResponseState.error,
//       data: null,
//       failure: failure,
//     );
//   }

//   /// Constructs a refreshing [ApiResponse] object.
//   ///
//   /// [data] contains the response data.
//   factory ApiResponse.refreshing(T data) {
//     return ApiResponse(state: ResponseState.loading, data: data, failure: null);
//   }

//   factory ApiResponse.paginate(T data) {
//     return ApiResponse(
//       state: ResponseState.paginate,
//       data: data,
//       failure: null,
//     );
//   }
// }


import 'package:ecommerce/core/helper/enums.dart';

import 'api_exception.dart';

/// Represents the response from an API call.
class ApiResponse<T> {
  final T? data;
  final MainFailure? failure;
  final ResponseState state;
  final String? statusCode;

  /// Constructs an [ApiResponse] object.
  ///
  /// [state] represents the state of the API response.
  /// [data] contains the response data.
  /// [failure] contains the failure information if the API call failed.
  /// [statusCode] contains the HTTP status code of the response.
  ApiResponse({
    required this.data,
    required this.failure,
    this.state = ResponseState.initial,
    this.statusCode,
  });

  /// Constructs an initial [ApiResponse] object.
  factory ApiResponse.initial() {
    return ApiResponse(
      state: ResponseState.initial,
      data: null,
      failure: null,
      statusCode: null,
    );
  }

  /// Constructs a loading [ApiResponse] object.
  factory ApiResponse.loading() {
    return ApiResponse(
      state: ResponseState.loading,
      data: null,
      failure: null,
      statusCode: null,
    );
  }

  /// Constructs a completed [ApiResponse] object.
  ///
  /// [data] contains the response data.
  /// [statusCode] contains the HTTP status code.
  factory ApiResponse.completed(T data, {int? statusCode}) {
    return ApiResponse(
      state: ResponseState.completed,
      data: data,
      failure: null,
      statusCode: statusCode.toString(),
    );
  }

  /// Constructs an error [ApiResponse] object.
  ///
  /// [failure] contains the failure information.
  /// [statusCode] contains the HTTP status code.
  factory ApiResponse.error(MainFailure failure, {int? statusCode}) {
    return ApiResponse(
      state: ResponseState.error,
      data: null,
      failure: failure,
      statusCode: statusCode.toString(),
    );
  }

  /// Constructs a refreshing [ApiResponse] object.
  ///
  /// [data] contains the response data.
  /// [statusCode] contains the HTTP status code.
  factory ApiResponse.refreshing(T data, {int? statusCode}) {
    return ApiResponse(
      state: ResponseState.loading,
      data: data,
      failure: null,
      statusCode: statusCode.toString(),
    );
  }

  /// Constructs a paginate [ApiResponse] object.
  ///
  /// [data] contains the response data.
  /// [statusCode] contains the HTTP status code.
  factory ApiResponse.paginate(T data, {int? statusCode}) {
    return ApiResponse(
      state: ResponseState.paginate,
      data: data,
      failure: null,
      statusCode: statusCode.toString(),
    );
  }
}