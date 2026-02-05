import 'package:bloc/bloc.dart';
import 'package:devspark_landingpage/core/appColors.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/constant.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/contactUs_section.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/footer.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/hero_section.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/howWork_section.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/nav-bar.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/viewNewsLetter.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/whatWeDo_section.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/widget/whoAre_section.dart';
import 'package:devspark_landingpage/features/landingpageFeature/viewModel/cubit/cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResponsiveLandipageView extends StatelessWidget {
  const ResponsiveLandipageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: 150.w,
              height: 600.h,
              child: Image.asset(
                "lib/assets/img/lightWebHero.png",
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Transform.rotate(
              angle: 3.1416, // 180 درجة بالـ راديان = π
              child: Container(
                width: 150.w,
                height: 600.h,
                child: Image.asset(
                  "lib/assets/img/lightWebHero.png",
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;

              if (width < 600) {
                return MobileLayout();
                // } else if (width < 1000) {
                //   return TapLayout();
              } else {
                return WebLayout();
              }
            },
          ),
        ],
      ),
    );
  }
}

class WebLayout extends StatelessWidget {
  const WebLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CubitCubit()..getData(),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          child: Column(
            children: [
              WebNavBar(),
              WebHeroSection(),
              WebWhoWe(),
              WebWhatDo(),
              WebHowWork(),
              WebContectUs(),
              WebViewNews(),
              WebFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

class TapLayout extends StatelessWidget {
  const TapLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Text("Nav Bar "),
          Text("Tap"),
          Text("Tap"),
          Text("Tap"),
          Text("Tap"),
          Text("Tap"),
          Text("Footer"),
        ],
      ),
    );
  }
}

class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: Constant.layout_H_Mobile),
        child: Column(
          children: [
            MobileNavBar(),
            MobileHeroSection(),
            MobileWhoWe(),
            MobileWhatDo(),
            MobileHowWork(),
            MobileContectUs(),
            MobileViewNews(),
            MobileFooter(),
          ],
        ),
      ),
    );
  }
}
// response["data"]["trackModelSection"][index]["iconPath"]