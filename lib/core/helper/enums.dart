enum FailureStatus {
  clientFailure,
  unauthorized,
  noInternet,
  serverFailure,
  parsingError,
  unknownError,
}

enum ResponseState { initial, loading, completed, error, paginate }