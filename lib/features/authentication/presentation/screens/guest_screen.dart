import 'package:flutter/material.dart';
import '../../../../core/resources/color_manager.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/border_button_widget.dart';
import '../../../../core/common_widgets/submit_button_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/routes_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

class GuestScreen extends StatelessWidget {
  const GuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.lightBackgroundd,
        body: Column(
          children: [
            Container(
              alignment: Alignment.bottomCenter,
              width: double.infinity,
              height: AppSize.s55.h,
              decoration: BoxDecoration(
                  color: ColorManager.lightBackgroundd,
                  image: const DecorationImage(
                    image: AssetImage(ImageAssets.backgroundLogo),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  )),
              child: Image.asset(ImageAssets.frontLogo),
            ),
            SizedBox(
              height: 8.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p10.w),
              child: Text(
                "مرحباً بك في تطبيق افق",
                overflow: TextOverflow.ellipsis,
                maxLines: MaxLinesValues.max2,
                textAlign: TextAlign.center,
                style: getSemiBoldStyle(
                    color: ColorManager.secondary, fontSize: FontSize.s22.sp),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p10.w),
              child: Text(
                "احصل على عمالة مدربة في وقت وجيز",
                overflow: TextOverflow.ellipsis,
                maxLines: MaxLinesValues.max2,
                textAlign: TextAlign.center,
                style: getRegularStyle(
                    color: ColorManager.secondary, fontSize: FontSize.s12.sp),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            SubmitButtonWidget(
              textWord: 'سجل الان',
              onTapFunc: () {
                Navigator.pushNamed(context, Routes.authScreenRoute);
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BorderButtonWidget(
              textWord: 'إستمرار كضيف',
              onTapFunc: () {},
            ),
          ],
        ),
      ),
    );
  }
}
