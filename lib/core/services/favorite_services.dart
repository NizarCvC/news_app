import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/services/local_database_services.dart';
import 'package:news_app/core/utils/app_constants.dart';

class FavoriteServices {
  Future<List<Article>> getSavedArticles() async {
    final articles = await LocalDatabaseServices().getStringList(
      AppConstants.savedNewsKey,
    );
    final List<Article> savedNews = [];
    if (articles != null) {
      for (int i = 0; i < articles.length; i++) {
        final article = Article.fromJson(articles[i]);
        savedNews.add(article);
      }
    }
    return savedNews;
  }
}