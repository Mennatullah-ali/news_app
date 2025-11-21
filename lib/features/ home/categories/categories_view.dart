import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/models/category_model.dart';

import 'category_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  REdgeInsets.all(15),
      child: Column(
        children: [
          Text("Good Morning\nHere is Some News For You", style: Theme.of(context).textTheme.titleMedium,),
          SizedBox(height: 10.h,),
          Expanded(
            child: ListView.separated(
                itemBuilder: (context, index)=> CategoryItem(category: CategoryModel.categories[index],),
                separatorBuilder: (context, index)=>SizedBox( height: 8.h,),
                itemCount: CategoryModel.categories.length),
          )
        ],
      ),
    );
  }
}
