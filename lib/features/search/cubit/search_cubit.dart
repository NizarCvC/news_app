import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/features/search/models/search_body.dart';
import 'package:news_app/features/search/services/search_services.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  final _searchServices = SearchServices();

  Future<void> search(String keyword) async {
    emit(Searching());
    try {
      final body = SearchBody(q: keyword);
      final response = await _searchServices.search(body);
      emit(SearchResultSuccess(response.articles ?? []));
    } catch (e) {
      emit(SearchResultError(e.toString()));
    }
  }
}
