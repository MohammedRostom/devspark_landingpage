import 'package:devspark_landingpage/core/appColors.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/components/Btn.dart';
import 'package:devspark_landingpage/core/constant.dart';
import 'package:devspark_landingpage/core/textSize.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class WebContectUs extends StatelessWidget {
  const WebContectUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: Constant.layout_H_web,
        vertical: Constant.layout_v_web,
      ),
      width: double.infinity,
      // color: Colors.lightGreenAccent,
      height: 1090.h,
      child: Container(
        child: Row(
          children: [
            Expanded(
              child: Container(
                // color: Colors.red,
                child: Column(
                  children: [
                    Headlines(),

                    SizedBox(height: 40),
                    _CardS(
                      Assets.facePage,
                      "Facebook Page 👀",
                      "DevSpark",
                      true,
                    ),
                    SizedBox(height: 24.w),
                    Row(
                      spacing: 24.w,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        _CardS(
                          Assets.whtsPage,
                          "WhatsApp Page",
                          "+201033251239",
                          false,
                        ),
                        _CardS(
                          Assets.emilPage,
                          "Email Page",
                          "hello@devspark.com",
                          false,
                        ),
                      ],
                    ),
                    // Row(children: [SizedBox(width: 8)]),
                    SizedBox(height: 24.w),
                    Expanded(
                      flex: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.whoBorderColor,
                            width: 00.88,
                          ),
                          borderRadius: BorderRadius.circular(14),
                          gradient: LinearGradient(
                            colors: [
                              AppColors.CardColor1,
                              AppColors.CardColor2,
                            ],
                          ),
                        ),
                        padding: EdgeInsets.all(20),
                        child: FormSend(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                child: Image.network(
                  Assets.conatctUs,
                  width: 1089.h,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _CardS(String iconsPath, title, subtitle, bool isFace) {
    return Expanded(
      flex: isFace ? 0 : 1,
      child: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          // mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              spacing: 8,
              children: [
                SvgPicture.network(iconsPath, width: 48.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 14.sp,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(color: Colors.white, fontSize: 16.sp),
                    ),
                  ],
                ),
              ],
            ),

            isFace
                ? Row(
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Visit page",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppColors.wordColor,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.insert_link_rounded,
                        color: AppColors.wordColor,
                      ),
                    ],
                  )
                : Text(""),
          ],
        ),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.whoBorderColor, width: 00.88),
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            colors: [AppColors.CardColor1, AppColors.CardColor2],
          ),
        ),
      ),
    );
  }
}

class FormSend extends StatelessWidget {
  const FormSend({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      child: Column(
        spacing: 20.h,
        children: [
          _InputConatct(name: "Name", hintText: "Your name", isTextArea: false),
          _InputConatct(
            name: "Email",
            hintText: "Your@email.com",
            isTextArea: false,
          ),
          _InputConatct(
            name: "Project Brief",
            hintText: "Tell us about your project...",
            isTextArea: true,
          ),
          SizedBox(height: 4.h),
          BtnSend(isfill: true, text: "Start Your Project"),
        ],
      ),
    );
  }
}

Widget BtnSend({required bool isfill, required String text}) {
  return GestureDetector(
    onTap: () {},
    child: Padding(
      padding: const EdgeInsets.all(2), // سمك الاوت لاين
      child: Container(
        width: double.infinity,
        height: 48.h,
        padding: EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          // الخلفية فاضية
          gradient: LinearGradient(
            colors: isfill
                ? [AppColors.btnColor1, AppColors.btnColor2]
                : [AppColors.bgColor, AppColors.bgColor],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextButton(
          onPressed: () {},
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 16.w),
              Text(text, style: TextStyle(fontSize: 20, color: Colors.white)),
              SizedBox(width: 8.w),
              Icon(Icons.send, color: Colors.white, size: 24),
            ],
          ),
        ),
      ),
    ),
  );
}

class _InputConatct extends StatelessWidget {
  _InputConatct({
    required this.isTextArea,
    required this.name,
    required this.hintText,
  });
  final String name, hintText;
  final bool isTextArea;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w300,
            color: Colors.white,
          ),
          name,
        ),
        TextFormField(
          maxLines: isTextArea ? 4 : 1,
          decoration: InputDecoration(
            fillColor: Colors.black.withOpacity(0.13),
            filled: true,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.whoBorderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.questBorderColor),
            ),
            hintText: hintText,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }
}

class Headlines extends StatelessWidget {
  const Headlines({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "How",
              style: TextStyle(
                fontSize: Textsize.heading2,
                fontWeight: FontWeight.bold,
                color: AppColors.wordColor,
              ),
            ),
            Text(
              " Are Contact Us ?",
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
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: Colors.white,
          ),
          "Let's start something great together",
        ),
        SizedBox(height: 16),
        Text(
          style: TextStyle(
            fontSize: Textsize.subtitle,
            fontWeight: FontWeight.w100,
            color: Colors.white.withOpacity(0.8),
          ),
          "Whether you have a clear vision or just an idea, we're here to help you build the perfect digital solution.",
        ),
      ],
    );
  }
}

class MobileContectUs extends StatelessWidget {
  const MobileContectUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Constant.layout_H_Mobile),
      width: double.infinity,
      // color: Colors.lightGreenAccent,
      height: 1686,
      child: Text("MobileContectUs"),
    );
  }
}
