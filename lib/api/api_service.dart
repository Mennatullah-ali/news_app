import 'dart:convert';

import 'package:news_app/api/models/sources_response/SourcesResponse.dart';
import 'package:news_app/models/category_model.dart';
import 'package:http/http.dart' as http;

class ApiService{

static const baseUrl="newsapi.org";
static const apiKey="f3660356f978484fb6849676b8a4f413";
static const sourcesEndPoint="/v2/top-headlines/sources";


  static Future<SourcesResponse>getSources(CategoryModel category)async{
    Uri url=Uri.https(baseUrl, sourcesEndPoint,{
      "apiKey": apiKey,
      "category":category.id
    });
    var serverResponse= await http.get(url);
    var jsonResponse= jsonDecode(serverResponse.body);
    return SourcesResponse.fromJson(jsonResponse);
  }
}