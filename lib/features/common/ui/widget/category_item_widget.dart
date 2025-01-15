
import 'package:crafty_bay/app/app_colors.dart';
import 'package:crafty_bay/features/product/ui/screen/product_list_screen.dart';
import 'package:flutter/material.dart';


class CategoryItemWidget extends StatelessWidget {
  const CategoryItemWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, ProductListScreen.name, arguments: 'Computer');
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.themecolor.withOpacity(0.14),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.computer,
              color: AppColors.themecolor,
              size: 40,
            ),
          ),
          const SizedBox(height: 8,),
          const Text('Computer',style: TextStyle(
            fontSize: 12,
            color: AppColors.themecolor,
            fontWeight: FontWeight.w500,
          
          ),)
        ],
      ),
    );
  }
}