import 'package:meta/meta.dart';

enum RequestResponseType { data, error, done }

@internal
class RequestResponse<T> {
  final RequestResponseType type;
  final T? data;
  final Object? exception;
  final StackTrace? stackTrace;

  factory RequestResponse.data(T data) {
    return RequestResponse._(type: RequestResponseType.data, data: data);
  }

  factory RequestResponse.error(Object? error, StackTrace? stack) {
    return RequestResponse._(
      type: RequestResponseType.error,
      exception: error,
      stackTrace: stack,
    );
  }

  factory RequestResponse.done() {
    return const RequestResponse._(type: RequestResponseType.done);
  }

  const RequestResponse._({
    required this.type,
    this.data,
    this.exception,
    this.stackTrace,
  });
}
