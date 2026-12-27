import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/config/api_config.dart';

class NewsException implements Exception {
  const NewsException(this.message);
  final String message;

  @override
  String toString() => message;
}

class NewsApiService {
  NewsApiService(this._client);
  final http.Client _client;

  Future<List<dynamic>> fetchTopHeadlines() async {
    final uri = Uri.https(ApiConfig.host, '/v2/top-headlines', {
      'country': 'us',
      'pageSize': '50',
    });

    try {
      final response = await _client.get(
        uri,
        headers: {'X-Api-Key': ApiConfig.apiKey},
      ).timeout(const Duration(seconds: 15));

      final body = jsonDecode(utf8.decode(response.bodyBytes))
          as Map<String, dynamic>;

      if (response.statusCode != 200 || body['status'] != 'ok') {
        throw NewsException(
          body['message'] as String? ?? 'Error ${response.statusCode}',
        );
      }
      return body['articles'] as List<dynamic>;
    } on NewsException {
      rethrow;
    } catch (_) {
      throw const NewsException('Could not load news. Check your connection.');
    }
  }
}
