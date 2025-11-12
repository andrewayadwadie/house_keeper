import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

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
                alignment: Alignment.centerRight,
                width: double.infinity,
                height: 10.h,
                decoration: BoxDecoration(
                    border: Border(
                  bottom: BorderSide(
                    //                   <--- right side
                    color: ColorManager.primary.withValues(alpha: 0.2),
                    width: AppSize.s2,
                  ),
                )),
                child: Container(
                  margin: const EdgeInsets.only(right: AppMargin.m20),
                  width: 30.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AutoSizeText(
                        "سلطان",
                        style: getBoldStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s16.sp),
                      ),
                      const SizedBox(
                        width: AppSize.s10,
                      ),
                      SvgPicture.asset(
                        ImageAssets.user,
                        width: 4.w,
                        height: 4.h,
                      ),
                    ],
                  ),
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
                top: 15.h,
                right: 0,
                left: 0,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: AppMargin.m20),
                  alignment: Alignment.center,
                  height: 50.h,
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                          flex: 3,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: AutoSizeText(
                              "عن الشركة",
                              style: getBoldStyle(
                                  color: ColorManager.black,
                                  fontSize: FontSize.s16.sp),
                            ),
                          )),
                      Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AutoSizeText(
                                  "من نحن",
                                  style: getMediumStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                                const SizedBox(
                                  width: AppSize.s8,
                                ),
                                Icon(
                                  Icons.info,
                                  size: AppSize.s20,
                                  color: ColorManager.darkGrey,
                                )
                              ],
                            ),
                          )),
                      Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AutoSizeText(
                                  "الفروع",
                                  style: getMediumStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                                const SizedBox(
                                  width: AppSize.s8,
                                ),
                                Icon(
                                  Icons.location_on,
                                  size: AppSize.s20,
                                  color: ColorManager.darkGrey,
                                )
                              ],
                            ),
                          )),
                      Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AutoSizeText(
                                  "الشروط والاحكام",
                                  style: getMediumStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                                const SizedBox(
                                  width: AppSize.s8,
                                ),
                                Icon(
                                  Icons.receipt_long_sharp,
                                  size: AppSize.s20,
                                  color: ColorManager.darkGrey,
                                )
                              ],
                            ),
                          )),
                      Expanded(
                          flex: 3,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: AutoSizeText(
                              "تواصل معنا",
                              style: getBoldStyle(
                                  color: ColorManager.black,
                                  fontSize: FontSize.s16.sp),
                            ),
                          )),
                      Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AutoSizeText(
                                  "واتساب",
                                  style: getMediumStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                                const SizedBox(
                                  width: AppSize.s8,
                                ),
                                Icon(
                                  Icons.wechat_sharp,
                                  size: AppSize.s20,
                                  color: ColorManager.darkGrey,
                                )
                              ],
                            ),
                          )),
                      Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AutoSizeText(
                                  "البريد الالكتروني",
                                  style: getMediumStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                                const SizedBox(
                                  width: AppSize.s8,
                                ),
                                Icon(
                                  Icons.mail,
                                  size: AppSize.s20,
                                  color: ColorManager.darkGrey,
                                )
                              ],
                            ),
                          )),
                      Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.centerRight,
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AutoSizeText(
                                  "اتصال",
                                  style: getMediumStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                                const SizedBox(
                                  width: AppSize.s8,
                                ),
                                Icon(
                                  Icons.phone_in_talk_sharp,
                                  size: AppSize.s20,
                                  color: ColorManager.darkGrey,
                                )
                              ],
                            ),
                          )),
                    ],
                  ),
                )),
            //!logout
            Positioned(
                top: 80.h,
                right: 0,
                left: 0,
                child: Container(
                  alignment: Alignment.centerRight,
                  width: double.infinity,
                  padding: const EdgeInsets.only(right: AppPadding.p20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AutoSizeText(
                        "تسجيل الخروج",
                        style: getBoldStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s14.sp),
                      ),
                      const SizedBox(
                        width: AppSize.s8,
                      ),
                      Icon(
                        Icons.logout_outlined,
                        size: AppSize.s20,
                        color: ColorManager.darkGrey,
                      )
                    ],
                  ),
                )),
            //! housekeeper types
          ],
        ),
      ),
    );
  }
}
