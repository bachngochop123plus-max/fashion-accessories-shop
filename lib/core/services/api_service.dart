import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../errors/failure.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _baseUrl = 'https://api.fashionaccessoriesshop.com/v1';
  static const Duration _timeout = Duration(seconds: 30);

  Map<String, String> _headers({String? token}) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParams,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/$endpoint').replace(
        queryParameters: queryParams,
      );
      final response = await _client
          .get(uri, headers: _headers(token: token))
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on HttpException {
      throw const ServerFailure(message: 'HTTP error');
    }
  }

  Future<Map<String, dynamic>> post(
    String endpoint, {
    required Map<String, dynamic> body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/$endpoint');
      final response = await _client
          .post(
            uri,
            headers: _headers(token: token),
            body: jsonEncode(body),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on HttpException {
      throw const ServerFailure(message: 'HTTP error');
    }
  }

  Future<Map<String, dynamic>> put(
    String endpoint, {
    required Map<String, dynamic> body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/$endpoint');
      final response = await _client
          .put(
            uri,
            headers: _headers(token: token),
            body: jsonEncode(body),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on HttpException {
      throw const ServerFailure(message: 'HTTP error');
    }
  }

  Future<void> delete(
    String endpoint, {
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/$endpoint');
      final response = await _client
          .delete(uri, headers: _headers(token: token))
          .timeout(_timeout);
      _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on HttpException {
      throw const ServerFailure(message: 'HTTP error');
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body) as Map<String, dynamic>;
      case 401:
        throw const AuthFailure(message: 'Unauthorized');
      case 404:
        throw const NotFoundFailure();
      case >= 500:
        throw ServerFailure(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      default:
        throw ServerFailure(
          message: 'Request failed with status: ${response.statusCode}',
          statusCode: response.statusCode,
        );
    }
  }

  void dispose() {
    _client.close();
  }
}
