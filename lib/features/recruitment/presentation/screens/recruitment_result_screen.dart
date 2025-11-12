import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/utils/enums.dart';
import 'recruitment_submition_screen.dart';
import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';
import '../../../../core/resources/asset_manager.dart';

import '../../../../core/resources/styles_manager.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../../domain/entities/housekeepers_entity.dart';
import '../bloc/recruitment_bloc.dart';
import '../widgets/filter_modal_widget.dart';

class RecruitmentResultScreen extends StatelessWidget {
  const RecruitmentResultScreen({super.key, required this.serviceType});
  final ServiceType serviceType;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 2.0,
          shadowColor: ColorManager.primary,
          foregroundColor: ColorManager.primary,
          toolbarHeight: 60,
          leading: GestureDetector(
            onTap: () {
              showBarModalBottomSheet(
                  context: context,
                  builder: (context) => const FilterModal(),
                  expand: true);
            },
            child: Padding(
              padding: const EdgeInsets.all(AppPadding.p5),
              child: SvgPicture.asset(
                ImageAssets.filter,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(
                  top: AppPadding.p5, right: AppPadding.p20),
              child: AutoSizeText(
                "النتائج",
                overflow: TextOverflow.ellipsis,
                maxLines: MaxLinesValues.max1,
                textAlign: TextAlign.right,
                style: getMediumStyle(
                    color: ColorManager.black, fontSize: FontSize.s16.sp),
              ),
            )
          ],
        ),
        body: BlocBuilder<RecruitmentBloc, RecruitmentState>(
            buildWhen: (previous, current) =>
                previous.housekeepersState != current.housekeepersState,
            builder: (context, state) {
              switch (state.housekeepersState) {
                case RequestState.loading:
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 30.h),
                      child: const CustomLoadinIndicator(),
                    ),
                  );
                case RequestState.error:
                  return Center(
                    child: AutoSizeText(
                      state.housekeepersMessage,
                      style: getSemiBoldStyle(
                          color: ColorManager.black, fontSize: FontSize.s12.sp),
                      maxLines: MaxLinesValues.max3,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );

                case RequestState.loaded:
                  return Container(
                    height: MediaQuery.of(context).size.height,
                    margin: const EdgeInsets.only(
                        top: AppMargin.m20,
                        right: AppMargin.m22,
                        left: AppMargin.m22),
                    child: ListView.builder(
                        itemCount: state.housekeepers!.length,
                        itemBuilder: (context, index) {
                          HouseKeepersResponse item =
                              state.housekeepers![index];
                          return GestureDetector(
                            onTap: () {
                              log("housekeeper : ${item.id}");
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          RecruitmentSubmitionScreen(
                                            housekeeperName: item.name,
                                            housekeeperId: item.id,
                                            serviceType: serviceType,
                                          )));
                            },
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(
                                      left: AppPadding.p5),
                                  alignment: Alignment.center,
                                  width: AppSize.s20,
                                  height: AppSize.s20,
                                  decoration: BoxDecoration(
                                      color: ColorManager.primary,
                                      borderRadius: BorderRadius.circular(
                                          RadiusValues.r100)),
                                  child: const Icon(
                                    Icons.arrow_back_ios,
                                    color: Colors.white,
                                    size: AppSize.s12,
                                  ),
                                ),
                                Expanded(
                                    child: Container(
                                  margin: const EdgeInsets.only(
                                      bottom: AppMargin.m12,
                                      left: AppMargin.m10),
                                  height: 9.h,
                                  decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: ColorManager.lightGrey
                                              .withValues(alpha: 0.2),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0,
                                              2), // changes position of shadow
                                        ),
                                      ],
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(
                                          RadiusValues.r15)),
                                  child: Row(
                                    children: [
                                      Expanded(
                                          flex: 8,
                                          child: Container(
                                            padding: const EdgeInsets.only(
                                                left: AppPadding.p10),
                                            alignment: Alignment.centerLeft,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                RichText(
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                          text: '7,666 Rs - ',
                                                          style: getMediumStyle(
                                                              color:
                                                                  ColorManager
                                                                      .primary,
                                                              fontSize: FontSize
                                                                  .s12.sp)),
                                                      TextSpan(
                                                          text: 'الراتب',
                                                          style: getMediumStyle(
                                                              color:
                                                                  ColorManager
                                                                      .black,
                                                              fontSize: FontSize
                                                                  .s12.sp)),
                                                    ],
                                                  ),
                                                ),
                                                RichText(
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                          text: 'الديانة - ',
                                                          style: getMediumStyle(
                                                              color:
                                                                  ColorManager
                                                                      .black,
                                                              fontSize: FontSize
                                                                  .s11.sp)),
                                                      TextSpan(
                                                          text: 'اسلام',
                                                          style: getMediumStyle(
                                                              color:
                                                                  ColorManager
                                                                      .black,
                                                              fontSize: FontSize
                                                                  .s11.sp)),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )),
                                      Expanded(
                                          flex: 6,
                                          child: Container(
                                            padding: const EdgeInsets.only(
                                                left: AppPadding.p10),
                                            alignment: Alignment.centerLeft,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                AutoSizeText(
                                                  item.name.isNotEmpty
                                                      ? item.name
                                                      : "إسم العاملة ",
                                                  textDirection:
                                                      TextDirection.rtl,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: MaxLinesValues.max1,
                                                  textAlign: TextAlign.right,
                                                  style: getBoldStyle(
                                                      color: ColorManager.black,
                                                      fontSize:
                                                          FontSize.s14.sp),
                                                ),
                                                AutoSizeText(
                                                  "فليبين-${item.age} سنة",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: MaxLinesValues.max1,
                                                  textDirection:
                                                      TextDirection.rtl,
                                                  textAlign: TextAlign.right,
                                                  style: getMediumStyle(
                                                      color: ColorManager.black,
                                                      fontSize:
                                                          FontSize.s11.sp),
                                                ),
                                              ],
                                            ),
                                          )),
                                      Expanded(
                                          flex: 4,
                                          child: SvgPicture.asset(
                                            ImageAssets.profile,
                                            width: AppSize.s50,
                                            height: AppSize.s50,
                                            fit: BoxFit.contain,
                                          )),
                                    ],
                                  ),
                                )),
                              ],
                            ),
                          );
                        }),
                  );
              }
            }),
      ),
    );
  }
}
