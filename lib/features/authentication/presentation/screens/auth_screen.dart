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

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: AppSize.s55.h,
            decoration: BoxDecoration(
                color: ColorManager.primary,
                image: const DecorationImage(
                  image: AssetImage(ImageAssets.authScreen),
                  fit: BoxFit.contain,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                )),
          ),
          SizedBox(
            height: 8.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppPadding.p10.w),
            child: Text(
              "احصل علي عاملة مًدربة في أسرع وقت",
              overflow: TextOverflow.ellipsis,
              maxLines: MaxLinesValues.max2,
              textAlign: TextAlign.center,
              style: getSemiBoldStyle(
                  color: ColorManager.secondary, fontSize: FontSize.s18.sp),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          SubmitButtonWidget(
            textWord: 'تسجيل دخول',
            onTapFunc: () {
              Navigator.pushNamed(context, Routes.loginScreenRoute);
            },
          ),
          const SizedBox(
            height: 20,
          ),
          BorderButtonWidget(
            textWord: 'إنشاء حساب',
            onTapFunc: () {
              Navigator.pushNamed(context, Routes.registerScreenRoute);
            },
          ),
        ],
      ),
    );
  }
}
