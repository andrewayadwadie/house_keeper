// ignore_for_file: must_be_immutable

import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:house_keeper/core/app/constants.dart';
import 'package:house_keeper/core/services/cache_helper.dart';
import 'package:house_keeper/features/hire/presentation/screens/hire_packages_screen.dart';
import 'package:house_keeper/features/recruitment/presentation/bloc/recruitment_bloc.dart';

import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../../core/resources/asset_manager.dart';

import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/font_manager.dart';

import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';

import '../../../../core/utils/enums.dart';
import '../../../hire/presentation/bloc/hire_bloc.dart';
import '../../../recruitment/presentation/screens/recruitment_type_screen.dart';

class HomeFeatureScreen extends StatelessWidget {
  HomeFeatureScreen({super.key});
  String userName = CachHelper.getData(key: Constants.prefsUserusername);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.lightBackgroundd,
        body: Stack(
          children: <Widget>[
            //! appBar
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                width: double.infinity,
                height: 10.h,
                margin: const EdgeInsets.only(right: AppMargin.m20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: SvgPicture.asset(
                        ImageAssets.homeLogo,
                        width: 10.w,
                        height: 12.h,
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Container(
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              flex: 6,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  AutoSizeText(
                                    "مرحباً $userName",
                                    textAlign: TextAlign.right,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: MaxLinesValues.max1,
                                    textDirection: TextDirection.rtl,
                                    style: getBoldStyle(
                                        color: ColorManager.primary,
                                        fontSize: FontSize.s14.sp),
                                  ),
                                  AutoSizeText(
                                    "كيف نخدمك اليوم ؟",
                                    textAlign: TextAlign.right,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: MaxLinesValues.max1,
                                    style: getMediumStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s13.sp),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: SvgPicture.asset(
                                ImageAssets.user,
                                width: 4.2.w,
                                height: 4.2.h,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            //! Background Inage
            Positioned(
                top: 11.h,
                right: 0,
                left: 0,
                child: Container(
                  alignment: Alignment.center,
                  height: 70.h,
                  width: double.infinity,
                  child: SvgPicture.asset(
                    ImageAssets.homeBackground,
                    width: 100.w,
                    height: 100.h,
                    fit: BoxFit.cover,
                  ),
                )),
            //! banner
            Positioned(
                top: 6.h,
                right: 0,
                left: 0,
                child: Container(
                  alignment: Alignment.center,
                  height: 40.h,
                  width: double.infinity,
                  child: SvgPicture.asset(
                    ImageAssets.homehomeBanner,
                    height: 42.h,
                    fit: BoxFit.cover,
                  ),
                )),
            //! services
            Positioned(
                top: 48.h,
                right: 0,
                left: 0,
                child: Container(
                  alignment: Alignment.center,
                  height: 13.h,
                  width: double.infinity,
                  child: Row(
                    children: [
                      //! transfer
                      Expanded(
                          child: GestureDetector(
                        onTap: () {
                          context.read<HireBloc>().add(GetCustomPackageEvent(
                              AppConstants.transferServiceId));
                          PersistentNavBarNavigator.pushNewScreen(
                            context,
                            screen: const HirePackagesScreen(
                              serviceType: ServiceType.transfer,
                            ),
                            withNavBar: false,
                            pageTransitionAnimation:
                                PageTransitionAnimation.cupertino,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(left: AppMargin.m20),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(RadiusValues.r15),
                              color:
                                  ColorManager.primary.withValues(alpha: 0.2)),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(ImageAssets.transferIcon),
                              const SizedBox(
                                height: AppSize.s10,
                              ),
                              AutoSizeText(
                                "نقل الخدمات",
                                style: getSemiBoldStyle(
                                    color: ColorManager.black,
                                    fontSize: FontSize.s13.sp),
                              )
                            ],
                          ),
                        ),
                      )),
                      //! Hire
                      Expanded(
                          child: GestureDetector(
                        onTap: () {
                          context.read<HireBloc>().add(GetCustomPackageEvent(
                              AppConstants.hireSerrviceId));
                          PersistentNavBarNavigator.pushNewScreen(
                            context,
                            screen: const HirePackagesScreen(
                              serviceType: ServiceType.hire,
                            ),
                            withNavBar: false,
                            pageTransitionAnimation:
                                PageTransitionAnimation.cupertino,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: AppMargin.m10),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(RadiusValues.r15),
                              color:
                                  ColorManager.primary.withValues(alpha: 0.2)),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(ImageAssets.timeIcon),
                              const SizedBox(
                                height: AppSize.s10,
                              ),
                              AutoSizeText(
                                "تأجير",
                                style: getSemiBoldStyle(
                                    color: ColorManager.black,
                                    fontSize: FontSize.s13.sp),
                              )
                            ],
                          ),
                        ),
                      )),
                      //! recruitment
                      Expanded(
                          child: GestureDetector(
                        onTap: () {
                          context
                              .read<RecruitmentBloc>()
                              .add(const GetEmploymentTypesEvent());
                          PersistentNavBarNavigator.pushNewScreen(
                            context,
                            screen: const RecruitmentTypeScreen(),
                            withNavBar: false,
                            pageTransitionAnimation:
                                PageTransitionAnimation.cupertino,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: AppMargin.m20),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(RadiusValues.r15),
                              color:
                                  ColorManager.primary.withValues(alpha: 0.2)),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(ImageAssets.dailyCalendarIcon),
                              const SizedBox(
                                height: AppSize.s10,
                              ),
                              AutoSizeText(
                                "استقدام",
                                style: getSemiBoldStyle(
                                    color: ColorManager.black,
                                    fontSize: FontSize.s13.sp),
                              )
                            ],
                          ),
                        ),
                      )),
                    ],
                  ),
                )),
            //!title
            Positioned(
                top: 62.h,
                right: 0,
                left: 0,
                child: Container(
                  margin: const EdgeInsets.only(
                      right: AppMargin.m20, bottom: AppMargin.m5),
                  alignment: Alignment.centerRight,
                  height: 5.h,
                  width: double.infinity,
                  child: AutoSizeText(
                    "باقات افق",
                    style: getBoldStyle(
                        color: ColorManager.black, fontSize: FontSize.s16.sp),
                  ),
                )),
            //! housekeeper types
            Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: EdgeInsets.only(bottom: 9.5.h),
                  height: 20.h,
                  width: double.infinity,
                  padding: const EdgeInsets.only(right: AppPadding.p10),
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(right: 10, left: 10),
                          width: 30.w,
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(RadiusValues.r15),
                              color: Colors.white),
                          padding: const EdgeInsets.all(AppPadding.p10),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          RadiusValues.r12),
                                      color: ColorManager.primary
                                          .withValues(alpha: 0.2)),
                                  width: double.infinity,
                                  alignment: Alignment.bottomCenter,
                                  height: 10.h,
                                  child: Image.asset(
                                    ImageAssets.lady,
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.only(
                                      top: AppMargin.m5, bottom: AppMargin.m5),
                                  child: AutoSizeText(
                                    "العاملات الافريقية",
                                    textAlign: TextAlign.right,
                                    style: getBoldStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s10.sp),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.only(
                                      bottom: AppMargin.m5),
                                  child: AutoSizeText(
                                    "أستقدام",
                                    textAlign: TextAlign.right,
                                    style: getRegularStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s10.sp),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.only(
                                      bottom: AppMargin.m5),
                                  child: AutoSizeText(
                                    "14.950 RS",
                                    textAlign: TextAlign.right,
                                    style: getRegularStyle(
                                        color: ColorManager.primary,
                                        fontSize: FontSize.s10.sp),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                )),
          ],
        ),
      ),
    );
  }
}
