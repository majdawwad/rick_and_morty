import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../error/failures.dart';

/// Thin wrapper around [http.Client].
/// All GET requests go through here so timeout and error handling
/// are centralised and testable.
class NetworkClient {
  final http.Client client;

  const NetworkClient({required this.client});

  Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await client
          .get(Uri.parse(url), headers: {'Content-Type': 'application/json'})
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw ServerFailure('HTTP ${response.statusCode}');
      }
    } on SocketException {
      throw const NetworkFailure();
    } on FormatException {
      throw const ServerFailure('Invalid JSON from server.');
    }
  }
}
