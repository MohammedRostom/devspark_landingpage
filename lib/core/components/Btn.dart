import 'package:flutter/material.dart';
import '../appColors.dart' show AppColors;

Widget Btn({required bool isfill, required String text}) {
  return TextButton(
    onPressed: () {},
    child: Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(500),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2), // سمك الاوت لاين
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            // الخلفية فاضية
            gradient: LinearGradient(
              colors: isfill
                  ? [AppColors.btnColor1, AppColors.btnColor2]
                  : [AppColors.bgColor, AppColors.bgColor],
            ),
            borderRadius: BorderRadius.circular(500),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 16),
              Text(text, style: TextStyle(fontSize: 20, color: Colors.white)),
              Icon(Icons.arrow_forward_sharp, color: Colors.white, size: 24),
            ],
          ),
        ),
      ),
    ),
  );
}
