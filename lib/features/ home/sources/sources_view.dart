import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/api/models/article_response/Article.dart';
import 'package:news_app/features/%20home/sources/article_item.dart';
import 'package:news_app/features/%20home/sources/articles_view_model.dart';
import 'package:news_app/features/%20home/sources/sources_view_model.dart';
import 'package:news_app/models/category_model.dart';
import 'package:provider/provider.dart';

class SourcesView extends StatefulWidget {
  SourcesView({super.key, required this.category});

  final CategoryModel category;

  @override
  State<SourcesView> createState() => _SourcesViewState();
}

class _SourcesViewState extends State<SourcesView> {
  late SourcesViewModel sourcesViewModel;
  late ArticlesViewModel articlesViewModel;

  @override
  void initState(){
    // TODO: implement initState
    super.initState();
    fetchData();
  }
  void fetchData()async{
    sourcesViewModel = SourcesViewModel();
    articlesViewModel = ArticlesViewModel();
    await sourcesViewModel.loadSources(widget.category);
    articlesViewModel.loadArticles(sourcesViewModel.sources[0]);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: sourcesViewModel),
        ChangeNotifierProvider.value(value: articlesViewModel)
      ],
        child: Column(
          children: [
            Consumer<SourcesViewModel>(
              builder: (context, sourcesViewModel, child) {
                if (sourcesViewModel.isLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (sourcesViewModel.errorMessage != null) {
                  return Center(
                    child: Text(
                      sourcesViewModel.errorMessage!,
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }
                return DefaultTabController(
                  length: sourcesViewModel.sources.length,
                  child: TabBar(
                    onTap: (index){
                      setState(() {
                        articlesViewModel.loadArticles(sourcesViewModel.sources[index]);
                      });
                    },
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    dividerColor: Colors.transparent,
                    tabs: sourcesViewModel.sources
                        .map((source) => Tab(text: source.name))
                        .toList(),
                  ),
                );
              },
            ),
            Consumer<ArticlesViewModel>(
              builder: (context, articlesViewModel, child) {
                if (articlesViewModel.isLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (articlesViewModel.errorMessage.isNotEmpty) {
                  return Center(
                    child: Text(
                      sourcesViewModel.errorMessage!,
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }
                List<Article> articles = articlesViewModel.articles;
                return Expanded(
                  child: ListView.separated(itemBuilder: ( context,  index) {
                    return ArticleItem(article: articles[index],);
                  },
                    separatorBuilder: ( context, index) =>SizedBox(height: 8.h,),
                    itemCount: articles.length,
                  ),
                );
              },
            ),
          ],
        ),
      );
  }
}
