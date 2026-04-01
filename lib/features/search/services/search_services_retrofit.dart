import 'package:dio/dio.dart';
import 'package:news_app/core/models/new_api_response.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/search/models/search_body.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'search_services_retrofit.g.dart';

@RestApi(baseUrl: AppConstants.baseUrl)
abstract class SearchServicesRetrofit {
  factory SearchServicesRetrofit(Dio dio, {String? baseUrl}) =
      _SearchServicesRetrofit;

  @GET(AppConstants.everything)
  Future<NewsApiResponse> search(@Body() SearchBody body);
}
