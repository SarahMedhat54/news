import 'package:flutter/material.dart';
import 'package:news/core/app_style.dart';
import 'package:news/model/article.dart';

class News extends StatelessWidget {
  final Article article;

  const News({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              article.urlToImage ?? "",
              height: MediaQuery.of(context).size.height * .2,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
         // 12.verticalSpace(),
          Text(
            article.title ?? "",
            style:AppTextStyles.white16Medium,
          ),
          //12.verticalSpace(),
          Row(
            children: [
              Expanded(
                child: Text(
                  "By : ${article.author}",
                  style: AppTextStyles.white16Medium,
                ),
              ),
             // 10.horizontalSpace(),
              Text(
                "${article.publishedAt}",
                style: AppTextStyles.white16Medium,
              ),
            ],
          )
        ],
      ),
    );
  }
}