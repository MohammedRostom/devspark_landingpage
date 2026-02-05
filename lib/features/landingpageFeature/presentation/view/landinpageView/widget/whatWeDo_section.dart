import 'package:devspark_landingpage/core/appColors.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/constant.dart';
import 'package:devspark_landingpage/core/textSize.dart';
import 'package:devspark_landingpage/features/landingpageFeature/viewModel/cubit/cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class WebWhatDo extends StatelessWidget {
  const WebWhatDo({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CubitCubit, CubitState>(
      builder: (context, state) {
        return Container(
          margin: EdgeInsets.symmetric(
            horizontal: Constant.layout_H_web,
            vertical: Constant.layout_v_web,
          ),
          width: double.infinity,
          // color: Colors.red,
          height: 948.h,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  // margin: EdgeInsets.only(left: 104.h),
                  // color: Colors.blue,
                  height: double.infinity,
                  child: Column(
                    spacing: 40.h,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "What",
                                style: TextStyle(
                                  fontSize: Textsize.heading2,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.wordColor,
                                ),
                              ),
                              Text(
                                " We Do ?",
                                style: TextStyle(
                                  fontSize: Textsize.heading2,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            style: TextStyle(
                              fontSize: Textsize.subtitle,
                              fontWeight: FontWeight.w100,
                              color: Colors.white.withOpacity(0.8),
                            ),
                            "Build Complete Digital Solutions From Design to Production",
                          ),
                        ],
                      ),

                      Column(
                        spacing: 24.h,
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GridView.builder(
                            shrinkWrap: true,
                            // physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  mainAxisExtent: 260.w,
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 24.h,
                                  crossAxisSpacing: 24.h,
                                  // childAspectRatio: 461 / 88,
                                ),
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              return WhatWeDo(
                                title: state is HomeLoaded
                                    ? state
                                          .homeData
                                          .servisesModelSection[index]
                                          .title
                                    : "",
                                subtitle: state is HomeLoaded
                                    ? state
                                          .homeData
                                          .servisesModelSection[index]
                                          .subTitle
                                    : "",
                                Icon: state is HomeLoaded
                                    ? state
                                          .homeData
                                          .servisesModelSection[index]
                                          .iconPath
                                    : "",
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  // color: Colors.green,
                  height: double.infinity,
                  child: Image.network(Assets.servises, fit: BoxFit.contain),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Row(
  //       children: [
  //         Expanded(
  //           child: Container(color: Colors.blue, height: double.infinity),
  //         ),
  //         Expanded(
  //           child: Container(color: Colors.green, height: double.infinity),
  //         ),
  //       ],
  //     ),
}

class WhatWeDo extends StatelessWidget {
  const WhatWeDo({
    super.key,
    required this.title,
    required this.subtitle,
    required this.Icon,
  });
  final String title;
  final String subtitle;
  final String Icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.whoBorderColor, width: 1),
        gradient: LinearGradient(
          colors: [AppColors.CardColor1, AppColors.CardColor2],
        ),
        borderRadius: BorderRadius.circular(16),
      ),

      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,

        children: [
          SvgPicture.network(Icon, fit: BoxFit.contain, width: 56.w),
          SizedBox(height: 20.h),
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,

            softWrap: true,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: Textsize.subtitle,
              fontWeight: FontWeight.w100,
            ),
          ),
        ],
      ),
    );
  }
}

class MobileWhatDo extends StatelessWidget {
  const MobileWhatDo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // color: Colors.red,
      height: 1164,
      child: Text("Mobile Who We"),
    );
  }
}
