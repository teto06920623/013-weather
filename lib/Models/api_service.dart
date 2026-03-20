import 'package:dio/dio.dart';
import 'model.dart'; // تأكد من استدعاء ملف الموديل الخاص بك

class ApiService {
  static final Dio _dio = Dio();

  static Future<List<Article>> fetchNews() async {
    try {
      final response = await _dio.get(
        'https://newsapi.org/v2/everything?q=tesla&apiKey=3fa826c5ab0448d7a54b1a01a0e10eb5',
      );

      if (response.statusCode == 200) {
        final newsResponse = NewsResponse.fromJson(response.data);
        return newsResponse.articles;
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('error $e');
    }
  }
}
