import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
  final cubit = BlocProvider.of<HomeCubit>(context);
    final textTheme = Theme.of(context).textTheme;
    return Drawer(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          SizedBox(
            width: double.infinity,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 105, 140, 238),
              ),
              child: Text(
                'News App',
                style: textTheme.headlineMedium!.copyWith(color: Colors.white),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.bookmark_border_rounded),
            title: Text('Saved News'),
            onTap: () => Navigator.of(context)
                .pushNamed(AppRoutes.favorite)
                .then((onValue) async {
                  await cubit.getRecommendNews();
                }),
          ),
        ],
      ),
    );
  }
}
