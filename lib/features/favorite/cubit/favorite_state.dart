part of 'favorite_cubit.dart';

sealed class FavoriteState {
  const FavoriteState();
}

final class FavoriteInitial extends FavoriteState {}

final class FavoriteLoading extends FavoriteState {}

final class FavoriteLoaded extends FavoriteState {
  final List<Article> articles;

  const FavoriteLoaded(this.articles);
}

final class FavoriteError extends FavoriteState {
  final String message;

  const FavoriteError(this.message);
}

final class SetFavoriteLoading extends FavoriteState {
  final String title;

  const SetFavoriteLoading(this.title);
}

final class FavoriteAdded extends FavoriteState {
  final String title;

  const FavoriteAdded(this.title);
}

final class FavoriteRemoved extends FavoriteState {
  final String title;

  const FavoriteRemoved(this.title);
}

final class SetFavoriteError extends FavoriteState {
  final String message;
  final String title;

  const SetFavoriteError(this.message, this.title);
}
