import 'package:dio/dio.dart';
import 'package:newsapp/servis/api_respond.dart';

class ApiService {
  static final Dio dio = Dio();
  static const String apikey = '1c896c04e6e04c7a970465e8bed9f0ea';
  static const String domain = 'https://newsapi.org';
  static const String baseUrl = '/v2';
  static const String topHeadlines = '/top-headlines';
  static const String country = 'us';
  static const String url =
      "$domain$baseUrl$topHeadlines?country=$country&apiKey=$apikey&page=page&pageSize=pageSize";

  static Future<ApiRespond> fetchNews(
    String categorymodel, {
    String? country,
    int? page,
    int? pageSize,
  }) async {
    try {
      final response = await dio.get(url,
        queryParameters: {
          'country': country,
          'category': categorymodel,
          'apiKey': apikey,
          'page': page,
          'pageSize': pageSize,
        },
      );
      if (response.statusCode == 200) {
        return ApiRespond.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('error $e');
    }
  }
}
