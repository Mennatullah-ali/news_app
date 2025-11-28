import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/models/category_model.dart';

import 'category_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key, required this.onCategoryItemClicked});
  final void Function(CategoryModel) onCategoryItemClicked;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  REdgeInsets.all(5),
      child: Column(
        children: [
          Text("Good Morning\nHere is Some News For You", style: Theme.of(context).textTheme.titleMedium,),
          SizedBox(height: 10.h,),
          Expanded(
            child: ListView.separated(
                padding: EdgeInsets.zero,
                itemBuilder: (context, index)=> InkWell(
                    onTap: (){
                      onCategoryItemClicked(CategoryModel.categories[index]);
                    },
                    child: CategoryItem(category: CategoryModel.categories[index],)),
                separatorBuilder: (context, index)=>SizedBox( height: 8.h,),
                itemCount: CategoryModel.categories.length),
          )
        ],
      ),
    );
  }
}
