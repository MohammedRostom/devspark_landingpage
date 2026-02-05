import 'package:devspark_landingpage/core/appColors.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/constant.dart';
import 'package:devspark_landingpage/core/textSize.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class WebFooter extends StatelessWidget {
  const WebFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: Constant.layout_H_web,
        vertical: Constant.layout_v_web,
      ),
      width: double.infinity,
      // color: Colors.blueGrey,
      height: 344.8,
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 48,
                          child: Image.network(Assets.Logo),
                        ),
                        SizedBox(height: 16),
                        Text(
                          "Sparking ideas into powerful digital products.\nWeb & mobile solutions built for the future.",
                          style: TextStyle(
                            fontSize: Textsize.subtitle,
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Quick Links",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: Textsize.title,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(height: 8),
                        ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            final items = [
                              "Home",
                              "Who We Are",
                              "Services",
                              "How work",
                            ];

                            return Text(
                              items[index],
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.5),
                                fontSize: Textsize.subtitle,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Connect With Us",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: Textsize.title,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: List.generate(3, (index) {
                            final items = [
                              Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: SvgPicture.network(Assets.facebook),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.network(Assets.Whats),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.network(Assets.Email),
                              ),
                            ];

                            return items[index];
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),
          Container(color: AppColors.divider, height: 2),
          SizedBox(height: 32),
          Text(
            "© 2026 DevSpark. All rights reserved,Design & Dev By:MhamdRustom.",
            style: TextStyle(
              fontSize: Textsize.subtitle,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}

class MobileFooter extends StatelessWidget {
  const MobileFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // color: Colors.blueGrey,
      height: 654.8,
      child: Text("MobileFooter"),
    );
  }
}
