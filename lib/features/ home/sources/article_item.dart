import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/api/models/article_response/Article.dart';
import 'package:news_app/core/resources/colors_manager.dart';

class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key, required this.article});
 final Article article;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(8),
      decoration: BoxDecoration(
      border: Border.all(
        color: ColorsManager.white,
        width: 1,
      ),
      borderRadius: BorderRadius.circular(16.r),
    ),
      child: Column(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage??"",
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),),
          SizedBox(height: 10.h,),
          Text(article.title??"", style: Theme.of(context).textTheme.titleSmall,),
          SizedBox(height: 10.h,),
          Row(
            children: [
              Expanded(child: Text("By: ${article.author}",style: Theme.of(context).textTheme.bodySmall,)),
              Expanded(child: Text(article.publishedAt??"", style: Theme.of(context).textTheme.bodySmall,)),
            ],
          )
        ],
      ),
    );
  }
}
