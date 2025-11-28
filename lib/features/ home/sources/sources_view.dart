import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/api/api_service.dart';
import 'package:news_app/api/models/sources_response/Source.dart';
import 'package:news_app/core/resources/colors_manager.dart';
import 'package:news_app/models/category_model.dart';

import 'article_item.dart';

class SourcesView extends StatelessWidget {
   SourcesView({super.key, required this.category});
   final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FutureBuilder(future: ApiService.getSources(category),
            builder: (context, snapShot){
          if(snapShot.connectionState==ConnectionState.waiting){
            return Center(child: CircularProgressIndicator());
          }
          if(snapShot.hasError){
            return Center(child: Text(snapShot.error.toString()),);
          }
          List<Source> sources= snapShot.data?.sources??[];
          return DefaultTabController(
              length: sources.length,
              child: TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  tabs: sources.map((source)=>
                      Tab(text: source.name,)).toList())
          );
            })
      ],
    );
  }
}
