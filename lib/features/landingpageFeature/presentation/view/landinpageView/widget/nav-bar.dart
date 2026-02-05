import 'package:devspark_landingpage/core/appColors.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/constant.dart';
import 'package:devspark_landingpage/features/landingpageFeature/viewModel/cubit/cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WebNavBar extends StatelessWidget {
  const WebNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Constant.layout_H_web),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.88),
        ),
      ),
      // color: const Color.fromARGB(27, 255, 235, 59),
      padding: EdgeInsets.only(top: 20),
      width: double.infinity,

      height: 100.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(height: 48.h, child: Image.network(Assets.Logo)),
          Row(
            spacing: 16,
            children: [
              TextButton(
                onPressed: () {},
                child: Text(
                  "Home",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 16.sp,
                  ),
                ),
              ),
              // SizedBox(width: 24.w),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Who We Are",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16.sp,
                  ),
                ),
              ),
              // SizedBox(width: 24.w),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Services",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16.sp,
                  ),
                ),
              ),
              // SizedBox(width: 16.w),
              TextButton(
                onPressed: () {},
                child: Text(
                  "How work",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16.sp,
                  ),
                ),
              ),
              // SizedBox(width: 16.w),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Contact us",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ],
          ),

          BlocBuilder<CubitCubit, CubitState>(
            builder: (context, state) {
              return TextButton(
                onPressed: () {
                  context.read<CubitCubit>().openLink(
                    urlPath: "https://chrome.google.com/webstore?hl=en",
                  );
                },
                child: Container(
                  width: 192.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.btnColor1,
                        AppColors.btnColor2,
                        AppColors.btnColor3,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(500),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2), // سمك الاوت لاين
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 24.h),
                      decoration: BoxDecoration(
                        color: AppColors.bgColor, // الخلفية فاضية
                        borderRadius: BorderRadius.circular(500),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.call, color: Colors.white, size: 24),
                          SizedBox(width: 16),
                          Text(
                            "Contact us",
                            style: TextStyle(
                              fontSize: 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class MobileNavBar extends StatelessWidget {
  const MobileNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.88),
        ),
      ),
      // color: const Color.fromARGB(27, 255, 235, 59),
      padding: EdgeInsets.only(top: 20),
      width: double.infinity,

      height: 100.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Image.asset(Assets.Lo , fit: BoxFit.cover),
          Image.network(Assets.Lo),
          Row(
            children: [
              Container(
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.btnColor1,
                      AppColors.btnColor2,
                      AppColors.btnColor3,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(500),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2), // سمك الاوت لاين
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: AppColors.bgColor, // الخلفية فاضية
                      borderRadius: BorderRadius.circular(500),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.call, color: Colors.white, size: 24),
                        SizedBox(width: 16),
                        Text(
                          "Contact us",
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              CircleAvatar(
                backgroundColor: Colors.transparent,
                child: Image.network(Assets.menu),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// class MobileNavBar extends StatelessWidget {
//   const MobileNavBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       // color: Colors.black,
//       height: 60,
//       child: Text("MobileNavBar"),
//     );
//   }
// }
