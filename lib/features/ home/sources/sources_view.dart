import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/resources/colors_manager.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/models/source_model.dart';

import 'article_item.dart';

class SourcesView extends StatelessWidget {
   SourcesView({super.key});
  List<Source> sources=[
    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),

    Source(id: "bloomberg",
        name: "Bloomberg",
        description: "Bloomberg delivers business and markets news, data, analysis, and video to the world, featuring stories from Businessweek and Bloomberg News.",
        url: "http://www.bloomberg.com",
        category: "business",
        language: "en",
        country: "us"),

    Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),
  ];
  List<Article> articles=[
    Article(
        source: Source(id: "argaam",
        name: "Argaam",
        description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
        url: "https://www.argaam.com",
        category: "business",
        language: "ar",
        country: "sa"),
        author: "Joel Khalili",
        title: "Inside a Wild Bitcoin Heist: Five-Star Hotels, Cash-Stuffed Envelopes, and Vanishing Funds",
        description: "Sophisticated crypto scams are on the rise. But few of them go to the lengths one bitcoin mining executive experienced earlier this year.",
        url: "https://www.wired.com/story/bitcoin-scam-mining-as-service/",
        urlToImage: "https://media.wired.com/photos/6913b909f757bec53ccf7811/191:100/w_1280,c_limit/Bitcoin-Heist-Business-1304706668.jpg",
        publishedAt: "2025-11-17T10:00:00Z",
        content: "As Kent Halliburton stood in a bathroom at the Rosewood Hotel in central Amsterdam, thousands of miles from home, running his fingers through an envelope filled with 10,000 in crisp banknotes, he sta… [+2362 chars]"),
    Article(
        source: Source(id: "argaam",
            name: "Argaam",
            description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
            url: "https://www.argaam.com",
            category: "business",
            language: "ar",
            country: "sa"),
        author: "Joel Khalili",
        title: "Inside a Wild Bitcoin Heist: Five-Star Hotels, Cash-Stuffed Envelopes, and Vanishing Funds",
        description: "Sophisticated crypto scams are on the rise. But few of them go to the lengths one bitcoin mining executive experienced earlier this year.",
        url: "https://www.wired.com/story/bitcoin-scam-mining-as-service/",
        urlToImage: "https://media.wired.com/photos/6913b909f757bec53ccf7811/191:100/w_1280,c_limit/Bitcoin-Heist-Business-1304706668.jpg",
        publishedAt: "2025-11-17T10:00:00Z",
        content: "As Kent Halliburton stood in a bathroom at the Rosewood Hotel in central Amsterdam, thousands of miles from home, running his fingers through an envelope filled with 10,000 in crisp banknotes, he sta… [+2362 chars]"),
    Article(
        source: Source(id: "argaam",
            name: "Argaam",
            description: "ارقام موقع متخصص في متابعة سوق الأسهم السعودي تداول - تاسي - مع تغطيه معمقة لشركات واسعار ومنتجات البتروكيماويات , تقارير مالية الاكتتابات الجديده ",
            url: "https://www.argaam.com",
            category: "business",
            language: "ar",
            country: "sa"),
        author: "Joel Khalili",
        title: "Inside a Wild Bitcoin Heist: Five-Star Hotels, Cash-Stuffed Envelopes, and Vanishing Funds",
        description: "Sophisticated crypto scams are on the rise. But few of them go to the lengths one bitcoin mining executive experienced earlier this year.",
        url: "https://www.wired.com/story/bitcoin-scam-mining-as-service/",
        urlToImage: "https://media.wired.com/photos/6913b909f757bec53ccf7811/191:100/w_1280,c_limit/Bitcoin-Heist-Business-1304706668.jpg",
        publishedAt: "2025-11-17T10:00:00Z",
        content: "As Kent Halliburton stood in a bathroom at the Rosewood Hotel in central Amsterdam, thousands of miles from home, running his fingers through an envelope filled with 10,000 in crisp banknotes, he sta… [+2362 chars]"),

  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
            length: sources.length,
            child: TabBar(
              isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                tabs: sources.map((source)=>
                    Tab(text: source.name,)).toList())
        ),
        Expanded(
            child: ListView.separated(
              padding: REdgeInsets.symmetric(horizontal: 8, vertical: 16),
                itemBuilder: (context,index)=>ArticleItem(article: articles[index],),
                separatorBuilder: (context,index)=>SizedBox(height: 16.h,),
                itemCount:articles.length )
        )
      ],
    );
  }
}
