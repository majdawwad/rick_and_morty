/// Base failure class. All domain-layer errors extend this.
abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// Returned when the remote server responds with a non-200 status.
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'A server error occurred.']);
}

/// Returned when the device has no internet connection.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection.']);
}

/// Returned when reading/writing to the local database fails.
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'No cached data available.']);
}
