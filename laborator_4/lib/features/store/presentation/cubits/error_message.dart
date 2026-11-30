import 'package:fashion_store/core/error/failure.dart';

String errorMessage(Object error) {
  return error is Failure
      ? error.message
      : 'Something went wrong. Please try again.';
}
