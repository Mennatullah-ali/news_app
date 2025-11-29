import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:news_app/api/models/article_response/Article.dart';
import 'package:news_app/api/models/article_response/ArticleResponse.dart';

import 'package:news_app/api/models/sources_response/Source.dart';
import 'package:news_app/api/models/sources_response/SourcesResponse.dart';
import 'package:news_app/models/category_model.dart';
import 'package:http/http.dart' as http;

class ApiService{

static const baseUrl="newsapi.org";
static const apiKey="f3660356f978484fb6849676b8a4f413";
static const sourcesEndPoint="/v2/top-headlines/sources";
static const articlesEndPoint="/v2/everything";


  static Future<Either<String,List<Source>>>getSources(CategoryModel category)async{
    Uri url=Uri.https(baseUrl, sourcesEndPoint,{
      "apiKey": apiKey,
      "category":category.id
    });
    try{
      var serverResponse = await http.get(url);
      var jsonResponse = jsonDecode(serverResponse.body);
      SourcesResponse sourcesResponse = SourcesResponse.fromJson(jsonResponse);
      if (sourcesResponse.status == "error") {
        return left(sourcesResponse.message ?? '');
      } else {
        return right(sourcesResponse.sources ?? []);
      }
    }catch(exception){
      if(exception is SocketException){
        return left("No internet connection");
      }
      else if(exception is HttpException){
        return left("Couldn't find the post");
      }
      else{
        return left("Bad response format");
      }
    }
  }



  static Future<Either<String, List<Article>>> getArticles(Source source,[String? searchKey])async{

    Map<String,dynamic> params={
      "apiKey":apiKey,
      "sources":source.id
    };

    if(searchKey!= null){
      params["q"]=searchKey;
    }

    Uri url=Uri.https(baseUrl, articlesEndPoint,params);


    try{
      var serverResponse = await http.get(url);
      var jsonResponse = jsonDecode(serverResponse.body);
      ArticleResponse articleResponse = ArticleResponse.fromJson(jsonResponse);
      if (articleResponse.status == "error") {
        return left(articleResponse.message ?? '');
      } else {
        print(articleResponse.articles!.length);
        return right(articleResponse.articles ?? []);
      }
    }catch(exception){
      if(exception is SocketException){
        return left("No internet connection");
      }
      else if(exception is HttpException){
        return left("Couldn't find the post");
      }
      else{
        return left("Bad response format");
      }
    }
}
}