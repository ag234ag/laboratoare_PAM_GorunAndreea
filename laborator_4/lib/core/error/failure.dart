sealed class Failure implements Exception {
  const Failure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No connection to the server.']);
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message, {this.statusCode});

  final int? statusCode;
}

final class ParsingFailure extends Failure {
  const ParsingFailure([super.message = 'Unexpected server response.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure(this.productId)
    : super('Product "$productId" was not found.');

  final String productId;
}
