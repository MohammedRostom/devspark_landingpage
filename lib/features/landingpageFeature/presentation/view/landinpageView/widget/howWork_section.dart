import 'package:cached_network_image/cached_network_image.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/constant.dart';
import 'package:flutter/material.dart';

class WebHowWork extends StatelessWidget {
  const WebHowWork({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.symmetric(horizontal: Constant.layout_H_web),
      width: double.infinity,
      // color: Colors.blue,
      // height: 698,
      child: CachedNetworkImage(imageUrl: Assets.how, fit: BoxFit.contain),
    );
  }
}

class MobileHowWork extends StatelessWidget {
  const MobileHowWork({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Constant.layout_H_Mobile),
      width: double.infinity,
      // color: Colors.blue,
      height: 1283,
      child: Text("MobileHowWork"),
    );
  }
}
