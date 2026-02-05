import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/components/Btn.dart';
import 'package:devspark_landingpage/core/textSize.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class WebViewNews extends StatelessWidget {
  const WebViewNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(),
      width: double.infinity,
      // color: const Color.fromARGB(44, 104, 58, 183),
      height: 513.h,
      child: Stack(
        children: [
          Image.network(Assets.news, fit: BoxFit.cover, width: double.infinity),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                SvgPicture.asset(Assets.proooooo, fit: BoxFit.fill, width: 88),
                SizedBox(height: 16),
                Text(
                  "Have an idea? Let's turn it into ",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Textsize.heading2,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "Real product.",
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: Textsize.heading2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Start your project today and see your vision come to life",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: Textsize.subtitle,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                SizedBox(height: 20),
                Btn(isfill: false, text: "Start your project"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MobileViewNews extends StatelessWidget {
  const MobileViewNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.deepPurple,
      height: 513,
      child: Text("Mobile View News"),
    );
  }
}
