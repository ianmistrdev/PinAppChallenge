import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pinapp_challenge/config/api_client/response_is_valid_extension.dart';

class ApiClient {
  ApiClient._();

  static final ApiClient _instance = ApiClient._();

  static ApiClient get instance => _instance;
  final _dio = Dio();

  Future<List> get({
    required String url,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      Response response;

      response = await _dio.get(url, queryParameters: parameters);

      if (response.isValid()) {
        return response.data;
      }

      return [];
    } on DioException catch (error) {
      debugPrint(error.message);
      rethrow;
    }
  }
}
