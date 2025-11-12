import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

class SummaryItemWidget extends StatelessWidget {
  const SummaryItemWidget(
      {super.key,
      required this.flex,
      required this.title,
      required this.data,
      required this.dataColor});
  final int flex;
  final String title;
  final String data;
  final Color dataColor;
  @override
  Widget build(BuildContext context) {
    return Expanded(
        flex: flex,
        child: Container(
          alignment: flex == 2 ? Alignment.topCenter : Alignment.center,
          margin: flex == 2
              ? EdgeInsets.only(
                  top: 2.h,
                )
              : null,
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 7,
                child: Container(
                  alignment:
                      flex == 2 ? Alignment.topRight : Alignment.centerRight,
                  padding: const EdgeInsets.only(right: AppPadding.p20),
                  child: AutoSizeText(
                    data,
                    overflow: TextOverflow.ellipsis,
                    style: getBoldStyle(
                        color: dataColor, fontSize: FontSize.s13.sp),
                  ),
                ),
              ),
              if (flex == 2)
                Container(
                  color: ColorManager.lightGrey.withValues(alpha: 0.7),
                  width: AppSize.s1,
                  height: 3.h,
                ),
              Expanded(
                flex: 4,
                child: Container(
                  alignment:
                      flex == 2 ? Alignment.topRight : Alignment.centerRight,
                  margin: flex == 2
                      ? EdgeInsets.only(
                          bottom: 6.h,
                        )
                      : const EdgeInsets.only(
                          top: AppMargin.m20, bottom: AppMargin.m20),
                  decoration: BoxDecoration(
                      border: flex != 2
                          ? Border(
                              left: BorderSide(
                                  color: ColorManager.lightGrey
                                      .withValues(alpha: 0.7),
                                  width: AppSize.s1))
                          : null),
                  child: AutoSizeText(
                    title,
                    overflow: TextOverflow.ellipsis,
                    textAlign: flex == 2 ? TextAlign.start : TextAlign.center,
                    style: getSemiBoldStyle(
                        color: ColorManager.black, fontSize: FontSize.s12.sp),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
