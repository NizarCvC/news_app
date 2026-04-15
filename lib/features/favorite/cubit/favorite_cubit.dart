import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/services/local_database_services.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/services/favorite_services.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  final localDatabaseServices = LocalDatabaseServices();
  final favoriteServices = FavoriteServices();

  Future<void> getSavedArticles() async {
    emit(FavoriteLoading());
    try {
      final savedArticles = await favoriteServices.getSavedArticles();
      for (int i = 0; i < savedArticles.length; i++) {
        savedArticles[i] = savedArticles[i].copyWith(isFavorite: true);
      }
      emit(FavoriteLoaded(savedArticles));
    } catch (e) {
      emit(FavoriteError(e.toString()));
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
