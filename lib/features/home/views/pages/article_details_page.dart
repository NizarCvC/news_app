import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/features/home/views/widgets/custom_icon_button.dart';
import 'package:intl/intl.dart';

class ArticleDetailsPage extends StatelessWidget {
  final Article articleInfo;
  const ArticleDetailsPage({super.key, required this.articleInfo});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textTheme = Theme.of(context).textTheme;
    final parseDate = DateTime.parse(
      articleInfo.publishedAt ?? DateTime.now().toString(),
    );
    final publishedAt = DateFormat.yMMMMd().format(parseDate);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CustomIconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
            onPressed: Navigator.of(context).pop,
            backgroundColor: Colors.black26,
          ),
        ),
        actions: [
          CustomIconButton(
            icon: Icon(Icons.bookmark_border, color: Colors.white),
            onPressed: Navigator.of(context).pop,
            backgroundColor: Colors.black26,
          ),
          CustomIconButton(
            icon: Icon(Icons.more_horiz, color: Colors.white),
            onPressed: Navigator.of(context).pop,
            backgroundColor: Colors.black26,
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: size.height * 0.46,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl:
                        articleInfo.urlToImage ?? AppConstants.defaultImageUrl,
                    fit: .cover,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: size.height * 0.29,
                    right: 8.0,
                    left: 8.0,
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        articleInfo.description ?? '',
                        maxLines: 2,
                        overflow: .ellipsis,
                        style: textTheme.headlineSmall!.copyWith(
                          fontWeight: .w600,
                          color: (articleInfo.urlToImage == null)
                              ? Colors.black
                              : Colors.white,
                        ),
                      ),
                      SizedBox(height: size.height * 0.005),
                      Text(
                        '${articleInfo.author ?? ''} • $publishedAt',
                        style: textTheme.labelSmall!.copyWith(
                          fontWeight: .w600,
                          color: (articleInfo.urlToImage == null)
                              ? Colors.black
                              : Colors.white,
                        ),
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: size.height * 0.42),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(36.0),
                        topRight: Radius.circular(36.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: .start,
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            articleInfo.source!.name ?? '',
                            maxLines: 1,
                            overflow: .ellipsis,
                            style: textTheme.headlineSmall!.copyWith(
                              fontWeight: .w600,
                            ),
                          ),
                          SizedBox(height: size.height * 0.015),
                          Text(
                            (articleInfo.description ?? '') +
                                (articleInfo.description ?? '') +
                                (articleInfo.description ?? ''),
                            style: textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
