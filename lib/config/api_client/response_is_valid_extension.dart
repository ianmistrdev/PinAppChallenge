import 'package:dio/dio.dart';

extension ResponseIsValid on Response {
  bool isValid() {
    return statusCode! == 200 && !statusMessage!.contains('Error');
  }
}
