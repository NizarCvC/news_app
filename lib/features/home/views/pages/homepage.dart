import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/widgets/article_item.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/app_drawer.dart';
import 'package:news_app/features/home/views/widgets/custom_carousel_slider.dart';
import 'package:news_app/features/home/views/widgets/custom_icon_button.dart';
import 'package:news_app/features/home/views/widgets/title_headline_widget.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final GlobalKey<ScaffoldState> _globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = BlocProvider.of<HomeCubit>(context);
    return Scaffold(
      key: _globalKey,
      drawer: const AppDrawer(),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: DrawerButton(
            onPressed: () => _globalKey.currentState!.openDrawer(),
          ),
        ),
        actions: [
          CustomIconButton(
            icon: Icon(Icons.search, color: Colors.black),
            onPressed: () {
              Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamed(AppRoutes.search);
            },
            backgroundColor: Colors.grey[200]!,
          ),
          CustomIconButton(
            icon: Icon(Icons.notifications_none_rounded, color: Colors.black),
            onPressed: () {},
            backgroundColor: Colors.grey[200]!,
          ),
          SizedBox(width: size.width * 0.01),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                TitleHeadlineWidget(title: 'Breaking News', onTap: () {}),
                SizedBox(
                  height: size.height * 0.3,
                  child: BlocBuilder<HomeCubit, HomeState>(
                    bloc: cubit,
                    buildWhen: (previous, current) =>
                        current is TopHeadlinesLoading ||
                        current is TopHeadlinesLoaded ||
                        current is TopHeadlinesError,
                    builder: (context, state) {
                      if (state is TopHeadlinesLoading) {
                        return Center(
                          child: CircularProgressIndicator.adaptive(),
                        );
                      } else if (state is TopHeadlinesLoaded) {
                        final articles = state.articles;
                        return CustomCarouselSlider(articles: articles ?? []);
                      } else if (state is TopHeadlinesError) {
                        return Center(
                          child: Text(
                            state.message,
                            style: Theme.of(context).textTheme.headlineLarge!
                                .copyWith(color: Colors.red),
                          ),
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),
                ),
                TitleHeadlineWidget(title: 'Recommendation', onTap: () {}),
                BlocBuilder(
                  bloc: cubit,
                  buildWhen: (previous, current) =>
                      current is RecommendNewsLoading ||
                      current is RecommendNewsLoaded ||
                      current is RecommendNewsError,
                  builder: (context, state) {
                    if (state is RecommendNewsLoading) {
                      return Center(
                        child: CircularProgressIndicator.adaptive(),
                      );
                    } else if (state is RecommendNewsLoaded) {
                      final articles = state.articles ?? [];
                      return ListView.builder(
                        itemCount: articles.length,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) =>
                            ArticleItem(article: articles[index]),
                      );
                    } else if (state is RecommendNewsError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: Theme.of(context).textTheme.headlineLarge!
                              .copyWith(color: Colors.red),
                        ),
                      );
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
