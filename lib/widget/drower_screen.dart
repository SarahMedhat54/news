import 'package:flutter/material.dart';
import 'package:news/core/app_colors.dart';
import 'package:news/core/app_style.dart';

class DrowerScreen extends StatelessWidget {
  const DrowerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        child: Column(
          children: [
            Container(
              color: AppColors.white,
              child: Center(
                child: Text("News App", style: AppTextStyles.black16Medium),
              ),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.home_filled, color: AppColors.white),
                ),
                Text("Go To Home", style: AppTextStyles.white16Medium),
                Divider(color: Colors.grey, thickness: 2),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent
                  ),
                  child: DropdownButton(
                    value: 1,
                    items: [
                      DropdownMenuItem(value: 1, child: Text("Light")),
                      DropdownMenuItem(value: 2, child: Text("Dark")),
                    ],
                    onChanged:(value) {

                    } ,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
