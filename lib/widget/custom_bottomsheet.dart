import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';

class CustomBottomsheet extends StatelessWidget {
  const CustomBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration:BoxDecoration(
        color: AppColors.white,
        borderRadius:BorderRadius.only(
          topLeft:  Radius.circular(16),
          topRight: Radius.circular(16),
        )
      ) ,
       child: Column(
         children: [
           
         ],
       ),
    );
  }
}
