import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';
import 'package:news/model/article.dart';
import 'package:news/widget/drower_screen.dart';

import '../../core/app_style.dart';

class DetailsNews extends StatelessWidget {
  final Article article;
  const DetailsNews({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: DrowerScreen(),
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(article.title ?? "", style: AppTextStyles.black16Medium),
              const SizedBox(height: 10),
              Text("By: ${article.author ?? "Unknown"}", style: AppTextStyles.white16Medium),
              const SizedBox(height: 20),
              Text(
                article.content ?? article.description ?? "No Content Available",
                style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
