import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/models/article.dart';
import 'package:intl/intl.dart';
import 'package:news_app/features/favorite/cubit/favorite_cubit.dart';

class ArticleItem extends StatelessWidget {
  final Article article;

  const ArticleItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final parseDate = DateTime.parse(
      article.publishedAt ?? DateTime.now().toString(),
    );
    final publishedAt = DateFormat.yMMMMd().format(parseDate);
    final size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => FavoriteCubit(),
      child: InkWell(
        onTap: () {
          Navigator.of(
            context,
            rootNavigator: true,
          ).pushNamed(AppRoutes.articleDetails, arguments: article);
        },
        child: SizedBox(
          height: size.height * 0.2,
          width: size.width * 0.5,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16.0),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl:
                          article.urlToImage ?? AppConstants.defaultImageUrl,
                      fit: .cover,
                      height: size.height * 0.15,
                      width: size.width * 0.35,
                    ),
                    PositionedDirectional(
                      top: 4,
                      end: 4,
                      child: Builder(
                        builder: (context) {
                          final cubit = BlocProvider.of<FavoriteCubit>(context);
                          return BlocBuilder<FavoriteCubit, FavoriteState>(
                            bloc: cubit,
                            buildWhen: (previous, current) =>
                                (current is SetFavoriteLoading &&
                                    current.title == article.title) ||
                                (current is FavoriteAdded &&
                                    current.title == article.title) ||
                                (current is FavoriteRemoved &&
                                    current.title == article.title) ||
                                (current is SetFavoriteError &&
                                    current.title == article.title),
                            builder: (context, state) {
                              if (state is SetFavoriteLoading) {
                                return Center(
                                  child:
                                      const CircularProgressIndicator.adaptive(),
                                );
                              } else if (state is FavoriteAdded ||
                                  state is FavoriteRemoved) {
                                return IconButton(
                                  onPressed: () async =>
                                      await cubit.saveArticle(article),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white30,
                                  ),
                                  icon: Icon(
                                    (state is FavoriteAdded)
                                        ? Icons.bookmark_outlined
                                        : Icons.bookmark_border,
                                    color: Colors.white,
                                  ),
                                );
                              }
                              return IconButton(
                                onPressed: () async =>
                                    await cubit.saveArticle(article),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.white30,
                                ),
                                icon: Icon(
                                  (article.isFavorite)
                                      ? Icons.bookmark_outlined
                                      : Icons.bookmark_border,
                                  color: Colors.white,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: size.width * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      article.source?.name ?? '',
                      style: textTheme.bodySmall!.copyWith(
                        color: Colors.black26,
                      ),
                    ),
                    SizedBox(height: size.height * 0.01),
                    Text(article.title ?? '', maxLines: 3, overflow: .ellipsis),
                    SizedBox(height: size.height * 0.01),
                    Text(
                      '${article.author ?? ''} • $publishedAt',
                      maxLines: 2,
                      overflow: .ellipsis,
                      style: textTheme.bodySmall!.copyWith(
                        color: Colors.black26,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
