import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/services/local_database_services.dart';
import 'package:news_app/core/utils/app_constants.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  final localDatabaseServices = LocalDatabaseServices();

  Future<void> getSavedArticles() async {
    emit(FavoriteLoading());

    try {
      final savedArticles = await _convertListArticlesRawToArticle();
      for (var article in savedArticles) {
        article = article.copyWith(isFavorite: true);
      }
      emit(FavoriteLoaded(savedArticles));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<List<Article>> _convertListArticlesRawToArticle() async {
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
