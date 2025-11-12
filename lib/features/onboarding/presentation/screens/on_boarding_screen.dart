import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app/constants.dart';
import '../../../../core/common_widgets/submit_button_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/routes_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../../../../core/services/cache_helper.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = AppConstants.zero;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.white,
        body: Column(
          children: [
            Expanded(
              flex: 3,
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  buildPage(context, ImageAssets.oboarding1,
                      'إستمتعي بوقتك و دعي امور المنزل علي ', 'افق'),
                  buildPage(context, ImageAssets.oboarding2,
                      'إستمتعي بوقتك مع العائلة', ''),
                  buildPage(context, ImageAssets.oboarding3,
                      'ترتيب أمور ضيوفك على ', 'افق'),
                ],
              ),
            ),
            //! indicator and sign button
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  //!indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:
                        List.generate(3, (index) => buildDot(index, context)),
                  ),
                  const SizedBox(height: AppSize.s40),
                  //! sign button
                  SubmitButtonWidget(
                      textWord: "سجل الأن",
                      onTapFunc: () async {
                        await CachHelper.saveData(
                            key: Constants.prefIsFirstTimeKey, value: false);
                        if (!context.mounted) return;
                        Navigator.pushReplacementNamed(
                            context, Routes.guestScreen);
                      }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPage(BuildContext context, String imagePath, String description,
      String lastWord) {
    return Stack(
      children: [
        //! images
        Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: double.infinity,
            height: AppSize.s50.h,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: AppSize.s50.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: double.infinity,
                    height: AppSize.s20.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          ColorManager.white,
                          ColorManager.white.withValues(alpha: 0.9),
                          ColorManager.white.withValues(alpha: 0.6),
                          ColorManager.white.withValues(alpha: 0.3),
                          ColorManager.white.withValues(alpha: 0.2),
                          ColorManager.white.withValues(alpha: 0.1),
                          ColorManager.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        //! Description
        Positioned(
          bottom: 4.h,
          right: AppSize.s0,
          left: AppSize.s0,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppPadding.p20.w),
            child: RichText(
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: MaxLinesValues.max2,
              text: TextSpan(
                text: description,
                style: getBoldStyle(
                    color: ColorManager.secondary, fontSize: FontSize.s20.sp),
                children: [
                  TextSpan(
                    text: lastWord,
                    style: getBoldStyle(
                        color: ColorManager.primary, fontSize: FontSize.s20.sp),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildDot(int index, BuildContext context) {
    return Container(
      height: AppSize.s8,
      width: AppSize.s8,
      margin: const EdgeInsets.symmetric(horizontal: AppMargin.m5),
      decoration: BoxDecoration(
        color: _currentPage == index ? ColorManager.primary : Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }
}
