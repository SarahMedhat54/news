import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';
import 'package:news/core/app_style.dart';

import '../../api/api.dart';
import '../../model/article.dart';
import '../home/news_app/news.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(backgroundColor: AppColors.black),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              onSubmitted: (value){
                ApiManager.searchNews(value);
              },
              style: AppTextStyles.white16Medium,
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: AppTextStyles.black16Medium,
                prefixIcon: Icon(Icons.search, color: AppColors.gray),
                suffixIcon: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: AppColors.gray),
                ),
                filled: true,
                fillColor: AppColors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide:  BorderSide(color: AppColors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.white, width: 2),
                )
              ),
            ),
            SizedBox(height: 16,),
            Expanded(
              child: query.isEmpty
                  ? const Center(child: Text("Start typing to search...", style: TextStyle(color: Colors.white)))
                  : FutureBuilder<List<Article>>(
                future: ApiManager.searchNews(query),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Colors.white));
                  }
                  if (snapshot.hasError || snapshot.data == null) {
                    return const Center(child: Text("No Results Found", style: TextStyle(color: Colors.white)));
                  }

                  var articles = snapshot.data!;
                  return ListView.builder(
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      return News(article: articles[index]);
                    },
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
