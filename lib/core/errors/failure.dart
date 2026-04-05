import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure({required String message, this.statusCode})
      : super(message);

  @override
  List<Object?> get props => [message, statusCode];
}

class NetworkFailure extends Failure {
  const NetworkFailure({String message = 'No internet connection'})
      : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure({String message = 'Cache error'}) : super(message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({String message = 'Resource not found'})
      : super(message);
}

class AuthFailure extends Failure {
  const AuthFailure({String message = 'Authentication failed'})
      : super(message);
}

class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;
  const ValidationFailure({
    String message = 'Validation error',
    this.fieldErrors,
  }) : super(message);

  @override
  List<Object?> get props => [message, fieldErrors];
}

class UnknownFailure extends Failure {
  const UnknownFailure({String message = 'Unknown error occurred'})
      : super(message);
}
