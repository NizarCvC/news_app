import 'package:dio/dio.dart';
import 'package:news_app/core/models/new_api_response.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/search/models/search_body.dart';

class SearchServices {
  final dio = Dio();

  Future<NewsApiResponse> search(SearchBody body) async {
    try {
      dio.options.baseUrl = AppConstants.baseUrl;
      final headers = {'Authorization': 'Bearer ${AppConstants.apiKey}'};
      final response = await dio.get(
        AppConstants.everything,
        queryParameters: body.toMap(),
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        return NewsApiResponse.fromJson(response.data);
      } else {
        throw Exception(response.statusMessage);
      }
    } catch (e) {
      rethrow;
    }
  }
}
