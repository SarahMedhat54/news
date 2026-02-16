import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';
import 'package:news/core/app_style.dart';

class CustomDetailsButton extends StatelessWidget {
  final VoidCallback onPressed;
  const CustomDetailsButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize:  Size(double.infinity, 50),
        backgroundColor: AppColors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14),),
      ),
        onPressed:onPressed , child: Text(
      "View Full Article" ,style: AppTextStyles.white16Medium,
    ));
  }
}
