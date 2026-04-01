import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/features/favorite/cubit/favorite_cubit.dart';
import 'package:news_app/features/favorite/views/favorite_page.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/features/home/views/pages/article_details_page.dart';
import 'package:news_app/features/home/views/pages/homepage.dart';
import 'package:news_app/features/search/cubit/search_cubit.dart';
import 'package:news_app/features/search/views/pages/search_page.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) {
              final cubit = HomeCubit();
              cubit.getRecommendNews();
              cubit.getTopHeadlines();
              return cubit;
            },
            child: const Homepage(),
          ),
        );
      case AppRoutes.articleDetails:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) {
            final Article articleInfo = settings.arguments as Article;
            return ArticleDetailsPage(articleInfo: articleInfo);
          },
        );
      case AppRoutes.search:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => SearchCubit(),
            child: const SearchPage(),
          ),
        );
      case AppRoutes.favorite:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) {
              final cubit = FavoriteCubit();
              cubit.getSavedArticles();
              return cubit;
            },
            child: const FavoritePage(),
          ),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route defined'))),
        );
    }
  }
}
