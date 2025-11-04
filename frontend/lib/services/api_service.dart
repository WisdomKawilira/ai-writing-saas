import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config.dart';
import '../models/content_model.dart';

class ApiService {
  static String get baseUrl => Config.apiBaseUrl;
  
  Future<ContentResponse> generateContent(ContentRequest request) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/enhanced-generate'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer mock-token',
      },
      body: json.encode(request.toJson()),
    );

    if (response.statusCode == 200) {
      return ContentResponse.fromJson(json.decode(response.body));
    } else if (response.statusCode == 402) {
      throw Exception('Insufficient credits. Please upgrade your plan.');
    } else {
      throw Exception('Failed to generate content: ${response.statusCode}');
    }
  }

  Future<List<dynamic>> getContentHistory() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/content/history'),
      headers: {
        'Authorization': 'Bearer mock-token',
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch content history');
    }
  }

  Future<Map<String, dynamic>> createCheckoutSession(String priceId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/create-checkout-session'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({'price_id': priceId}),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to create checkout session');
    }
  }

  // New method for SEO analysis
  Future<Map<String, dynamic>> analyzeSEO(String content, List<String> keywords) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/seo-analyze'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'content': content,
        'keywords': keywords,
      }),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to analyze SEO');
    }
  }
}
