import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

class AllerrgiesItemWidget extends StatelessWidget {
  const AllerrgiesItemWidget(
      {super.key,
      this.onClick,
      required this.country,
      required this.flg,
      required this.oiginalSalary,
      required this.discountSalary,
      required this.title,
      required this.description});
  final Function()? onClick;
  final String country;
  final String flg;
  final String oiginalSalary;
  final String discountSalary;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        width: double.infinity,
        height: 13.h,
        margin: const EdgeInsets.only(bottom: AppMargin.m12),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: ColorManager.lightGrey.withValues(alpha: 0.2),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 2), // changes position of shadow
              ),
            ],
            color: Colors.white,
            borderRadius: BorderRadius.circular(RadiusValues.r15)),
        child: Row(
          children: [
            //! picture
            Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p5, vertical: AppPadding.p3),
                  margin: const EdgeInsets.symmetric(
                      horizontal: AppMargin.m10, vertical: AppMargin.m12),
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                      color: ColorManager.primary.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(RadiusValues.r10)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        flg,
                      ),
                      AutoSizeText(
                        country,
                        overflow: TextOverflow.ellipsis,
                        maxLines: MaxLinesValues.max1,
                        textAlign: TextAlign.right,
                        style: getBoldStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s13.sp),
                      ),
                    ],
                  ),
                )),
            //! salary
            Expanded(
                flex: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      oiginalSalary,
                      overflow: TextOverflow.ellipsis,
                      maxLines: MaxLinesValues.max1,
                      textAlign: TextAlign.left,
                      style: getMediumStyle(
                          color: ColorManager.lightGrey,
                          decoration: TextDecoration.lineThrough,
                          fontSize: FontSize.s10.sp),
                    ),
                    AutoSizeText(
                      discountSalary,
                      overflow: TextOverflow.ellipsis,
                      maxLines: MaxLinesValues.max1,
                      textAlign: TextAlign.left,
                      style: getMediumStyle(
                          color: ColorManager.primary,
                          fontSize: FontSize.s12.sp),
                    ),
                  ],
                )),
            //!info
            Expanded(
                flex: 3,
                child: Container(
                  margin: const EdgeInsets.only(right: AppMargin.m10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AutoSizeText(
                        title,
                        overflow: TextOverflow.ellipsis,
                        maxLines: MaxLinesValues.max2,
                        textAlign: TextAlign.right,
                        style: getBoldStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s12.sp),
                      ),
                      AutoSizeText(
                        description,
                        overflow: TextOverflow.ellipsis,
                        maxLines: MaxLinesValues.max4,
                        textAlign: TextAlign.right,
                        style: getMediumStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s10.sp),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
