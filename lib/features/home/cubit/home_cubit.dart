import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/services/local_database_services.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/favorite/services/favorite_services.dart';
import 'package:news_app/features/home/models/top_headlines_body.dart';
import 'package:news_app/features/home/services/home_services.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final homeServices = HomeServices();
  final localDatabaseServices = LocalDatabaseServices();
  final favoriteServices = FavoriteServices();

  Future<void> getTopHeadlines() async {
    emit(TopHeadlinesLoading());
    try {
      final body = TopHeadlinesBody(category: 'business', page: 1, pageSize: 7);
      final result = await homeServices.getTopHeadlines(body);
      emit(TopHeadlinesLoaded(result.articles));
    } catch (e) {
      emit(TopHeadlinesError(e.toString()));
    }
  }

  Future<void> getRecommendNews() async {
    emit(RecommendNewsLoading());
    try {
      final body = TopHeadlinesBody(category: 'general', page: 1, pageSize: 15);
      final result = await homeServices.getTopHeadlines(body);
      final articles = result.articles ?? [];
      final savedArticles = await favoriteServices.getSavedArticles();
      for (int i = 0; i < articles.length; i++) {
        final isSavedArticle = savedArticles.any(
          (e) => e.title == articles[i].title,
        );
        if (isSavedArticle) {
          articles[i] = articles[i].copyWith(isFavorite: true);
        }
      }
      emit(RecommendNewsLoaded(articles));
    } catch (e) {
      emit(RecommendNewsError(e.toString()));
    }
  }

  Future<void> saveArticle(Article article) async {
    emit(SetFavoriteLoading(article.title ?? ''));
    try {
      final savedArticles = await favoriteServices.getSavedArticles();
      final articleIndex = savedArticles.indexWhere(
        (e) => e.title == article.title,
      );
      if (articleIndex == -1) {
        savedArticles.add(article);
        await localDatabaseServices.setStringList(
          AppConstants.savedNewsKey,
          savedArticles.map((toElement) => toElement.toJson()).toList(),
        );
        emit(FavoriteAdded(article.title ?? ''));
      } else {
        savedArticles.remove(savedArticles[articleIndex]);
        await localDatabaseServices.setStringList(
          AppConstants.savedNewsKey,
          savedArticles.map((toElement) => toElement.toJson()).toList(),
        );
        emit(FavoriteRemoved(article.title ?? ''));
      }
    } catch (e) {
      emit(SetFavoriteError(e.toString(), article.title ?? ''));
    }
  }
}
