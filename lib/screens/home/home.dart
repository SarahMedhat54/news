import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';
import 'package:news/model/category.dart';
import 'package:news/screens/searcn_screen/search_screen.dart';
import 'package:news/widget/drower_screen.dart';

import 'news_app/news_tab.dart';

class Home extends StatefulWidget {
  final AppCategory category;

  const Home({super.key, required this.category});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        title: Text(widget.category.name),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen(),));
            },
            icon: Icon(Icons.search, color: AppColors.gray),
          ),
        ],
      ),
      body: NewsTab(widget.category),
      drawer: DrowerScreen(),
    );
  }
}
