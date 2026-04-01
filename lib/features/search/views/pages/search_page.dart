import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/widgets/article_item.dart';
import 'package:news_app/features/search/cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _searchCubit = SearchCubit();
  final _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Search'), scrolledUnderElevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search),
                suffixIcon: BlocBuilder<SearchCubit, SearchState>(
                  bloc: _searchCubit,
                  buildWhen: (previous, current) =>
                      current is Searching ||
                      current is SearchResultSuccess ||
                      current is SearchResultError,
                  builder: (context, state) {
                    if (state is Searching) {
                      return TextButton(onPressed: null, child: Text('Search'));
                    }
                    return TextButton(
                      onPressed: () async =>
                          await _searchCubit.search(_searchController.text),
                      child: Text('Search'),
                    );
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(32.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            SizedBox(height: size.height * 0.05),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                bloc: _searchCubit,
                buildWhen: (previous, current) =>
                    current is Searching ||
                    current is SearchResultSuccess ||
                    current is SearchResultError,
                builder: (context, state) {
                  if (state is Searching) {
                    return const Center(
                      child: CircularProgressIndicator.adaptive(),
                    );
                  } else if (state is SearchResultSuccess) {
                    final articles = state.articles;
                    return ListView.builder(
                      itemCount: articles.length,
                      padding: EdgeInsets.symmetric(vertical: 2),
                      itemBuilder: (context, index) =>
                          ArticleItem(article: articles[index]),
                    );
                  } else if (state is SearchResultError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: Theme.of(
                          context,
                        ).textTheme.headlineLarge!.copyWith(color: Colors.red),
                      ),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
