import 'package:flutter/material.dart';
import 'package:news_app/features/%20home/categories/categories_view.dart';
import 'package:news_app/features/%20home/sources/sources_view.dart';
import 'package:news_app/features/home_drawer/home_drawer.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      drawer: HomeDrawer(),
      body: SourcesView(),
    );
  }
}
