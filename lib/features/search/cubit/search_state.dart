part of 'search_cubit.dart';

sealed class SearchState {
  const SearchState();
}

final class SearchInitial extends SearchState {}

final class Searching extends SearchState {}

final class SearchResultSuccess extends SearchState {
  final List<Article> articles;

  const SearchResultSuccess(this.articles);
}

final class SearchResultError extends SearchState {
  final String message;

  const SearchResultError(this.message);
}
