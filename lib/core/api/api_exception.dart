import 'package:dio/dio.dart';
import 'package:ecommerce/core/helper/enums.dart';
import 'package:ecommerce/core/helper/extensions.dart';




class AbortFailure implements Exception {}

/// Represents a failure in the API.
class MainFailure implements Exception {
  final String message;
  final int? statusCode;
  final FailureStatus failureStatus;

  /// Constructs a [MainFailure] object.
  ///
  /// The [message] parameter is the error message.
  /// The [statusCode] parameter is the HTTP status code associated with the error.
  /// The [failureStatus] parameter is the custom code representing the failure status.
  MainFailure({
    required this.message,
    this.statusCode,
    this.failureStatus = FailureStatus.clientFailure,
  });

  @override
  String toString() =>
      '$message Error Code $statusCode  Custom code : $failureStatus';
}

/// A class that handles exceptions thrown by the API.
class AppException {
  /// Filters the API exceptions and returns the appropriate [MainFailure] object.
  ///
  /// The [e] parameter represents the exception that occurred.
  /// Returns a [MainFailure] object based on the type and status code of the exception.
  static MainFailure filterFailures(Object e) {
    if (e is DioException) {
      if (e.response?.statusCode == 401) {
        return MainFailure(
          message: "Unauthorized",
          statusCode: 401,
          failureStatus: FailureStatus.unauthorized,
        );
      } else if (e.response == null) {
        return MainFailure(
          message: "No internet, try again later.",
          failureStatus: FailureStatus.noInternet,
        );
      } else if (e.response!.statusCode != null &&
          e.response!.statusCode! >= 400 &&
          e.response!.statusCode! < 500) {
        print(e.response?.data);
        return MainFailure(
          message:
          ((e.response?.data ?? {}) as Map).get("detail") ??
              'Client error: ${e.response!.statusMessage}',
          failureStatus: FailureStatus.clientFailure,
          statusCode: e.response!.statusCode!,
        );
      } else if (e.response!.statusCode != null &&
          e.response!.statusCode! >= 500 &&
          e.response!.statusCode! < 600) {
        return MainFailure(
          message: 'Server error: ${e.response!.statusMessage}',
          failureStatus: FailureStatus.serverFailure,
          statusCode: e.response!.statusCode!,
        );
      } else {
        return MainFailure(
          message: "Something went wrong!",
          failureStatus: FailureStatus.unknownError,
        );
      }
    } else {
      return MainFailure(
        message: "Something went wrong!",
        failureStatus: FailureStatus.parsingError,
      );
    }
  }
}
