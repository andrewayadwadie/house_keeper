import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';

import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/routes_manager.dart';
import '../../../../core/resources/values_manager.dart';

class RecruitmentSuccessScreen extends StatefulWidget {
  const RecruitmentSuccessScreen({super.key});

  @override
  State<RecruitmentSuccessScreen> createState() =>
      _RecruitmentSuccessScreenState();
}

class _RecruitmentSuccessScreenState extends State<RecruitmentSuccessScreen> {
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: AppConstants.successhDelay),
        () => Navigator.pushReplacementNamed(context, Routes.homeScreenRoute));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.white,
        body: Center(
          child: Container(
            margin: const EdgeInsets.only(
              right: AppMargin.m22,
              left: AppMargin.m22,
            ),
            width: double.infinity,
            height: 50.h,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(RadiusValues.r15)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.done_rounded,
                    color: Colors.green, size: AppSize.s80),
                AutoSizeText(
                  "تم اتمام طلبك بنجاح",
                  style: getBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s18.sp),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: MaxLinesValues.max2,
                ),
                SizedBox(
                  height: 3.h,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: AutoSizeText(
                    "سوف تتلقى رسالة  تحتوي على تفاصيل العقد",
                    style: getMediumStyle(
                        color: ColorManager.black, fontSize: FontSize.s13.sp),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    maxLines: MaxLinesValues.max2,
                  ),
                ),
                SizedBox(
                  height: 5.h,
                ),
                AutoSizeText(
                  "شكرا على ثقتك في افق",
                  style: getMediumStyle(
                      color: ColorManager.primary, fontSize: FontSize.s14.sp),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: MaxLinesValues.max2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
