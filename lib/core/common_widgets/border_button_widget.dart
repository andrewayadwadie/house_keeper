import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../resources/color_manager.dart';
import '../resources/font_manager.dart';
import '../resources/styles_manager.dart';
import '../resources/values_manager.dart';

class BorderButtonWidget extends StatelessWidget {
  const BorderButtonWidget(
      {super.key, required this.textWord, required this.onTapFunc});
  final String textWord;
  final Function()? onTapFunc;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
      child: ElevatedButton(
        onPressed: onTapFunc,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: ColorManager.black, width: 0.5),
            borderRadius: BorderRadius.circular(
                RadiusValues.r8), // Set your desired radius
          ),
        ),
        child: Container(
          alignment: Alignment.center,
          width: AppSize.s80.w,
          height: AppSize.s5.h,
          child: AutoSizeText(
            textWord,
            overflow: TextOverflow.ellipsis,
            maxLines: MaxLinesValues.max2,
            style: getRegularStyle(
                color: ColorManager.black, fontSize: FontSize.s15.sp),
          ),
        ),
      ),
    );
  }
}
