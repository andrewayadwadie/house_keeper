import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

class ContractsScreen extends StatelessWidget {
  const ContractsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.lightBackgroundd,
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              //! AppBar
              Container(
                width: double.infinity,
                height: 10.h,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        //                   <--- right side
                        color: ColorManager.primary.withValues(alpha: 0.2),
                        width: AppSize.s2,
                      ),
                    )),
                padding: const EdgeInsets.only(left: AppPadding.p10),
                margin: const EdgeInsets.only(bottom: AppMargin.m20),
                child: Row(
                  children: [
                    const Expanded(
                      child: SizedBox(),
                    ),
                    Expanded(
                      child: AutoSizeText(
                        "العقود",
                        textAlign: TextAlign.center,
                        style: getMediumStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s16.sp),
                      ),
                    ),
                    Expanded(
                      child: SvgPicture.asset(
                        ImageAssets.homeLogo,
                        width: 10.w,
                        height: 12.h,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                    right: AppMargin.m20, bottom: AppMargin.m5),
                alignment: Alignment.centerRight,
                height: 5.h,
                width: double.infinity,
                child: AutoSizeText(
                  "عقودي",
                  style: getSemiBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s14.sp),
                ),
              ),
              SizedBox(
                height: 69.h,
                child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Container(
                        width: double.infinity,
                        height: 40.h,
                        margin: const EdgeInsets.only(
                            right: AppMargin.m20,
                            left: AppMargin.m20,
                            bottom: AppMargin.m20),
                        padding: const EdgeInsets.symmetric(
                            vertical: AppPadding.p30,
                            horizontal: AppPadding.p20),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(RadiusValues.r10)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                                flex: 1,
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: AutoSizeText(
                                    "الطلب : cccccccc",
                                    textDirection: TextDirection.rtl,
                                    style: getMediumStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s12.sp),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: MaxLinesValues.max1,
                                  ),
                                )),
                            Expanded(
                                flex: 1,
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: AutoSizeText(
                                    "إسم العاملة : monica",
                                    textDirection: TextDirection.rtl,
                                    style: getMediumStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s12.sp),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: MaxLinesValues.max1,
                                  ),
                                )),
                            Expanded(
                                flex: 1,
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: AutoSizeText(
                                    "حالة التأشيرة : تأشيرة صادرة",
                                    textDirection: TextDirection.rtl,
                                    style: getMediumStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s12.sp),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: MaxLinesValues.max1,
                                  ),
                                )),
                            Expanded(
                                flex: 1,
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: AutoSizeText(
                                    "نوع الخدمة : خدمة منزلية",
                                    textDirection: TextDirection.rtl,
                                    style: getMediumStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s12.sp),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: MaxLinesValues.max1,
                                  ),
                                )),
                            Expanded(
                                flex: 1,
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: AutoSizeText(
                                    "المدينة : الرياض",
                                    textDirection: TextDirection.rtl,
                                    style: getMediumStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s12.sp),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: MaxLinesValues.max1,
                                  ),
                                )),
                            Expanded(
                                flex: 2,
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  width: double.infinity,
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 28.w,
                                    height: 4.5.h,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            RadiusValues.r10),
                                        color: ColorManager.primary
                                            .withValues(alpha: 0.2)),
                                    child: AutoSizeText(
                                      "عرض التفاصيل",
                                      textDirection: TextDirection.rtl,
                                      style: getSemiBoldStyle(
                                          color: ColorManager.primary,
                                          fontSize: FontSize.s12.sp),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: MaxLinesValues.max1,
                                    ),
                                  ),
                                )),
                            Expanded(flex: 1, child: Container())
                          ],
                        ),
                      );
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
