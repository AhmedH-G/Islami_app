import 'package:flutter/material.dart';

class DotIndcator extends StatelessWidget {
  bool active;
  DotIndcator({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      margin: EdgeInsets.symmetric(horizontal: 5),
      height: 10,
      width: active ? 20 : 10,
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
      color: active ? AppColors.primaryColor :Colors.grey[400],
      borderRadius: BorderRadius.circular(20)
    ),);
  }
}

class AppColors {
  static const primaryColor = Color(0xFFE2BE7F);
}






