import 'package:cached_network_image/cached_network_image.dart';
import 'package:devspark_landingpage/core/appColors.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/textSize.dart';
import 'package:devspark_landingpage/features/landingpageFeature/viewModel/cubit/cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class WebHeroSection extends StatelessWidget {
  const WebHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 900.h,
      // color: Colors.amber,
      child: BlocBuilder<CubitCubit, CubitState>(
        builder: (context, state) {
          return Stack(
            children: [
              Container(
                child: Image(
                  image: NetworkImage(Assets.heroImage),
                  fit: BoxFit.fill,
                ),

                height: double.infinity,
                width: double.infinity,
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(500),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 4,
                            backgroundColor: AppColors.designToDeployColor1,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "DEV SPARK UI UX Design,Web Development,Mobile Apps, Dashboards & More",
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "Build Complete Digital Solutions",
                      style: TextStyle(
                        fontSize: Textsize.heading1,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "From ",
                          style: TextStyle(
                            fontSize: 44.sp,
                            fontWeight: FontWeight.bold,
                            backgroundColor: const Color.fromARGB(
                              24,
                              255,
                              255,
                              255,
                            ),
                          ),
                        ),
                        Text(
                          "Design to Production",
                          style: TextStyle(
                            fontSize: Textsize.heading1,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 90, 111, 248),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Web, Mobile & UI/UX solutions built to launch fast and grow strong",
                      style: TextStyle(fontSize: Textsize.subtitle),
                    ),
                    SizedBox(height: 48.h),

                    TextButton(
                      onPressed: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 70, 162, 237),
                          borderRadius: BorderRadius.circular(500),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1), // سمك الاوت لاين
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 24.w,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.btnColor1,
                                  AppColors.btnColor2,
                                  AppColors.btnColor3,
                                ],
                              ),
                              // الخلفية فاضية
                              borderRadius: BorderRadius.circular(500),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.facebook,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  "Start Your Project",
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              _TrackCard(state, 0, 430 - 20, 120 - 30),
              _TrackCard(state, 2, 300 - 50, 270 - 20),
              _TrackCard(state, 1, 150 - 50, 470 - 20),
              _TrackCard(state, 3, 100 - 50, 870 - 20),
              _TrackCard(state, 4, 130 - 50, 1190 - 20),
            ],
          );
        },
      ),
    );
  }

  Widget _TrackCard(CubitState state, int index, bottom, left) {
    return Positioned(
      bottom: bottom,
      left: left,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12),
            child: Row(
              spacing: 8,
              mainAxisAlignment: MainAxisAlignment.center,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  child: CachedNetworkImage(
                    placeholder: (context, url) => CircularProgressIndicator(),
                    imageUrl: state is HomeLoaded
                        ? state.homeData.trackModelSection[index].iconPath
                        : "",
                  ),
                ),

                Text(
                  state is HomeLoaded
                      ? state.homeData.trackModelSection[index].name
                      : "",
                  style: TextStyle(color: Colors.white, fontSize: 20.sp),
                ),
              ],
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.trackColor1, AppColors.trackColor2],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                topLeft: Radius.circular(0),
                bottomRight: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              border: Border.all(
                width: 1.w,
                color: AppColors.wordColor.withOpacity(0.2),
              ),
            ),
          ),
          CircleAvatar(radius: 6.r, backgroundColor: AppColors.pinnedColor),
        ],
      ),
    );
  }
}

class MobileHeroSection extends StatelessWidget {
  const MobileHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 666,
      // color: Colors.amber,
      child: Text("MobileHeroSection"),
    );
  }
}
