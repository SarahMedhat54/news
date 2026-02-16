import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';
import 'package:news/screens/details/details_news.dart';
import 'package:news/widget/custom_details_button.dart';

import '../model/article.dart';

class CustomBottomsheet extends StatelessWidget {
  final Article article;

  const CustomBottomsheet({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              article.urlToImage ?? "",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 16),
          Text(
            article.description ?? article.title ?? "",
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.black, fontSize: 14),
          ),
          SizedBox(height: 16),
          CustomDetailsButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsNews(article: article),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
