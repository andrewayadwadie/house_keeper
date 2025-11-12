import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

class DateTextFormField extends StatelessWidget {
  final String title;
  final String dateData;
  final bool isRegister;
  final Function()? onChooseDate;
  const DateTextFormField({
    super.key,
    required this.title,
    this.isRegister = false,
    this.onChooseDate,
    required this.dateData,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onChooseDate,
      child: Container(
        alignment: Alignment.center,
        height: 6.h,
        decoration: BoxDecoration(
            color: isRegister ? ColorManager.white : Colors.white,
            borderRadius: BorderRadius.circular(RadiusValues.r16)),
        child: Row(
          children: [
            Expanded(
                flex: 3,
                child: SizedBox(
                  child: Icon(
                    Icons.date_range_outlined,
                    color: ColorManager.black,
                    size: AppSize.s20,
                  ),
                )),
            Expanded(
              flex: 13,
              child: Container(
                  padding: const EdgeInsets.only(right: AppPadding.p23),
                  alignment: Alignment.centerRight,
                  child: AutoSizeText(
                    dateData,
                    style: getRegularStyle(
                        color: ColorManager.lightGrey,
                        fontSize: FontSize.s12.sp),
                    overflow: TextOverflow.ellipsis,
                  )),
            ),
            Expanded(
              flex: 6,
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(
                    top: AppMargin.m16, bottom: AppMargin.m16),
                width: 70,
                decoration: BoxDecoration(
                    border: Border(
                        left: BorderSide(
                            color:
                                ColorManager.lightGrey.withValues(alpha: 0.5),
                            width: AppSize.s2))),
                child: AutoSizeText(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: getSemiBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s12.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
