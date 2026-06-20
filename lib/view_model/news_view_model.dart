import 'package:news_app/model/headlinemodel.dart';
import 'package:news_app/reposetries/news_repo.dart';

class NewsViewModel {
  final _api = NewsRepo();
  Future<NewsHeadlinesmodel> fetchNews() async {
    final Response = await _api.fatchNews();

    return Response;
  }
}
