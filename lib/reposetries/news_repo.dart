import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/model/headlinemodel.dart';

class NewsRepo {
  Future<NewsHeadlinesmodel> fatchNews() async {
    final url = Uri.parse(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=f6c9d3a822d04baeacc5f71dbebb299e',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
     return NewsHeadlinesmodel.fromJson(body);
    } else {
      throw Exception('Failed to load news');
    }
  }
}
