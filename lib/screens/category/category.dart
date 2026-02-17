import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';
import 'package:news/core/app_style.dart';
import 'package:news/screens/home/home.dart';
import 'package:news/widget/drower_screen.dart';
import 'package:provider/provider.dart';

import '../../data/category_data.dart';


class Category extends StatelessWidget {
  Category({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        title: Text("Home"),
      ),
      drawer: DrowerScreen(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Good Morning \nHere is Some News For You",
              style:AppTextStyles.white16Medium,
              textAlign: TextAlign.start,
            ),
            Expanded(
                child: ListView.builder(
                    itemCount:categories.length,
                    itemBuilder: (context, index) {
                      return buildCategoryWidget(
                        context,
                        index,
                       categories[index],
                      );
                    }))
          ],
        ),
      ),
    );
  }

  buildCategoryWidget(BuildContext context, int index,  category) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          //AppRoutes.newsScreen(category),
          MaterialPageRoute(builder: (context) => Home(category: category),)
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 12),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(categories[index].image),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                crossAxisAlignment: index.isEven
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: AppTextStyles.white16Medium,
                  ),
                  //38.verticalSpace(),
                  Container(
                    decoration: BoxDecoration(
                        //color: context.primaryColor.withAlpha(125),
                        borderRadius: BorderRadius.circular(24)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (index.isEven) ...[
                          //16.horizontalSpace(),
                          Text("View all"),
                          //8.horizontalSpace(),
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.white,
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              color:AppColors.black,
                              size: 18,
                            ),
                          )
                        ],
                        if (index.isOdd) ...[
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.white,
                            child: Icon(
                              Icons.arrow_back_ios_rounded,
                              color: AppColors.black,
                              size: 18,
                            ),
                          ),
                         // 8.horizontalSpace(),
                          Text("View all"),
                          //16.horizontalSpace(),
                        ]
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}