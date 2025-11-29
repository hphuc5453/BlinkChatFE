import 'dart:convert';
import 'package:blink_chat/core/cache/secure_cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// A singleton helper class for making API requests.
///
/// It automatically handles adding required headers and query parameters
class APIHelper {
  // Singleton setup
  APIHelper._privateConstructor();

  static final APIHelper _instance = APIHelper._privateConstructor();

  factory APIHelper() => _instance;

  // Configuration and state
  late final String _baseUrl;
  static const Duration _timeoutDuration = Duration(seconds: 30);

  /// Initializes the APIHelper with the base URL for all subsequent requests.
  /// This must be called once at application startup.
  Future<void> init({required String baseUrl}) async {
    _baseUrl = baseUrl;
  }

  // --- Private Helper Methods ---
  /// Constructs the default headers for an API request, including Authorization.
  Future<Map<String, String>> _getHeaders() async {
    final token = await SecureCacheHelper().getAuthToken();
    final headers = {
      'content-type': 'application/json',
      'accept': 'application/json',
    };
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  /// Prepares the final URI by adding common query parameters.
  Future<Uri> _buildUri(String path, Map<String, dynamic>? queryParams) async {
    return Uri.parse(_baseUrl)
        .replace(path: path, queryParameters: queryParams);
  }

  void _logRequest(
      String method, Uri uri, Map<String, String> headers, Object? body) {
    debugPrint("===== API Request =====");
    debugPrint("Method: $method");
    debugPrint("URL: $uri");
    debugPrint("Headers: $headers");
    if (body != null) {
      debugPrint("Body: ${jsonEncode(body)}");
    }
    debugPrint("=======================");
  }

  void _logResponse(http.Response response) {
    debugPrint("===== API Response =====");
    debugPrint("Status: ${response.statusCode}");
    debugPrint("Body: ${response.body}");
    debugPrint("========================");
  }

  // --- Public API Methods ---

  Future<http.Response> get(String path,
      {Map<String, dynamic>? queryParams, Map<String, String>? headers}) async {
    final uri = await _buildUri(path, queryParams);
    final finalHeaders = await _getHeaders();
    if (headers != null) {
      finalHeaders.addAll(headers);
    }
    _logRequest("GET", uri, finalHeaders, null);
    final response = await http.get(uri, headers: finalHeaders).timeout(_timeoutDuration);
    _logResponse(response);
    return response;
  }

  Future<http.Response> post(String path,
      {Object? body,
      Map<String, dynamic>? queryParams,
      Map<String, String>? headers}) async {
    final uri = await _buildUri(path, queryParams);
    final finalHeaders = await _getHeaders();
    if (headers != null) finalHeaders.addAll(headers);

    _logRequest("POST", uri, finalHeaders, body);
    final response =
        await http.post(uri, headers: finalHeaders, body: jsonEncode(body)).timeout(_timeoutDuration);
    _logResponse(response);
    return response;
  }

  Future<http.Response> put(String path,
      {Object? body,
      Map<String, dynamic>? queryParams,
      Map<String, String>? headers}) async {
    final uri = await _buildUri(path, queryParams);
    final finalHeaders = await _getHeaders();
    if (headers != null) finalHeaders.addAll(headers);

    _logRequest("PUT", uri, finalHeaders, body);
    final response =
        await http.put(uri, headers: finalHeaders, body: jsonEncode(body)).timeout(_timeoutDuration);
    _logResponse(response);
    return response;
  }

  Future<http.Response> delete(String path,
      {Map<String, dynamic>? queryParams, Map<String, String>? headers}) async {
    final uri = await _buildUri(path, queryParams);
    final finalHeaders = await _getHeaders();
    if (headers != null) finalHeaders.addAll(headers);

    _logRequest("DELETE", uri, finalHeaders, null);
    final response = await http.delete(uri, headers: finalHeaders).timeout(_timeoutDuration);
    _logResponse(response);
    return response;
  }
}
