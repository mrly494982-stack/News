import '../models/article.dart';
import '../services/news_api_service.dart';

abstract interface class NewsRepository {
  Future<List<Article>> getTopHeadlines();
}

class NewsRepositoryImpl implements NewsRepository {
  NewsRepositoryImpl(this._service);
  final NewsApiService _service;

  @override
  Future<List<Article>> getTopHeadlines() async {
    final json = await _service.fetchTopHeadlines();
    return json
        .cast<Map<String, dynamic>>()
        .map(Article.fromJson)
        .where((a) => a.title != '[Removed]')
        .toList();
  }
}
