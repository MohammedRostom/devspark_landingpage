import 'package:devspark_landingpage/core/appColors.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/textSize.dart';
import 'package:devspark_landingpage/features/landingpageFeature/viewModel/cubit/cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WebWhoWe extends StatelessWidget {
  const WebWhoWe({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CubitCubit, CubitState>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = context.read<CubitCubit>();
        return Container(
          width: double.infinity,
          // color: Colors.red,
          height: 817.w,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  // color: Colors.green,
                  height: double.infinity,
                  child: Image.network(
                    Assets.whoWeAre,
                    fit: BoxFit.contain,

                    // height: 817.h
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(top: 20.r, right: 140.r),
                  // color: Colors.blue,
                  height: double.infinity,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Who Is",
                                style: TextStyle(
                                  fontSize: Textsize.heading2,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                " DevSpark ?",
                                style: TextStyle(
                                  fontSize: Textsize.heading2,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.wordColor,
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
                            "Web, Mobile & UI/UX solutions built to launch fast and grow strong",
                          ),
                        ],
                      ),
                      SizedBox(height: 40.h),

                      Column(
                        spacing: 24.h,
                        children: [
                          WhoCard(
                            Icon: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[0].iconPath
                                : "T",
                            title: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[0].title
                                : "T",
                            subtitle: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[0].subTitle
                                : "T",
                          ),

                          // ),
                          WhoCard(
                            Icon: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[1].iconPath
                                : "T",
                            title: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[1].title
                                : "T",
                            subtitle: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[1].subTitle
                                : "T",
                          ),

                          // ),
                          WhoCard(
                            Icon: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[2].iconPath
                                : "T",
                            title: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[2].title
                                : "T",
                            subtitle: state is HomeLoaded
                                ? state.homeData.whoAreModelSection[2].subTitle
                                : "T",
                          ),
                          // ),

                          // ),

                          // WhoCard(
                          //   Icon: "T",
                          //   title: "Startup-friendly",
                          //   subtitle: "Team",
                          // ),
                          // SizedBox(height: 20),
                          // WhoCard(
                          //   Icon: "T",
                          //   title: "Startup-friendly",
                          //   subtitle: "Team",
                          // ),
                          // SizedBox(height: 20),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class WhoCard extends StatelessWidget {
  const WhoCard({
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
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.whoBorderColor, width: 1),
        gradient: LinearGradient(
          colors: [AppColors.CardColor1, AppColors.CardColor2],
        ),
        borderRadius: BorderRadius.circular(16),
      ),

      // height: 88.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.network(Icon, fit: BoxFit.contain, width: 56.w),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: Textsize.title,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: Textsize.subtitle,
                  fontWeight: FontWeight.w100,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MobileWhoWe extends StatelessWidget {
  const MobileWhoWe({super.key});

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
