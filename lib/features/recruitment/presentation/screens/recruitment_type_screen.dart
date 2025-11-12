// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:house_keeper/core/resources/routes_manager.dart';
import 'package:house_keeper/features/recruitment/presentation/bloc/recruitment_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

import '../../../../core/utils/enums.dart';
import '../../domain/entities/types_entity.dart';

class RecruitmentTypeScreen extends StatelessWidget {
  const RecruitmentTypeScreen({super.key});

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
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 5.0),
              child: SvgPicture.asset(
                ImageAssets.homeLogo,
                width: 10.w,
                height: 10.h,
                fit: BoxFit.cover,
              ),
            )
          ],
        ),
        body: SingleChildScrollView(
          child: BlocBuilder<RecruitmentBloc, RecruitmentState>(
              buildWhen: (previous, current) =>
                  previous.typesState != current.typesState ||
                  previous.typeIndex != current.typeIndex,
              builder: (context, state) {
                switch (state.typesState) {
                  case RequestState.loading:
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 30.h),
                        child: const CustomLoadinIndicator(),
                      ),
                    );
                  case RequestState.error:
                    return GestureDetector(
                      onTap: () {
                        context
                            .read<RecruitmentBloc>()
                            .add(const GetEmploymentTypesEvent());
                      },
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.only(top: 30.h),
                          child: AutoSizeText(
                            state.typesMessage,
                            style: getSemiBoldStyle(
                                color: ColorManager.black,
                                fontSize: FontSize.s12.sp),
                            maxLines: MaxLinesValues.max3,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    );
                  case RequestState.loaded:
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.max,
                      children: <Widget>[
                        //! title
                        Container(
                          margin: EdgeInsets.only(
                              bottom: AppMargin.m30, top: AppSize.s10.h),
                          alignment: Alignment.center,
                          height: 5.h,
                          width: double.infinity,
                          child: AutoSizeText(
                            "اختر نوع التوظيف",
                            overflow: TextOverflow.ellipsis,
                            maxLines: MaxLinesValues.max1,
                            textAlign: TextAlign.center,
                            style: getBoldStyle(
                                color: ColorManager.black,
                                fontSize: FontSize.s16.sp),
                          ),
                        ),
                        //! options
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppMargin.m20),
                          margin: const EdgeInsets.only(
                            bottom: AppMargin.m30,
                          ),
                          alignment: Alignment.center,
                          height: 46.h,
                          width: double.infinity,
                          child: ListView.builder(
                              itemCount: state.types!.length,
                              itemBuilder: (context, index) {
                                EmploymentTypesEntity item =
                                    state.types![index];
                                return GestureDetector(
                                  onTap: () {
                                    context.read<RecruitmentBloc>().add(
                                        SelectRecruitmentTypeEvent(item.id));

                                    log("selected type = ${state.typeIndex}");
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    height: 6.h,
                                    padding:
                                        const EdgeInsets.all(AppPadding.p10),
                                    margin: const EdgeInsets.only(
                                        bottom: AppMargin.m16),
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(
                                            RadiusValues.r10)),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            flex: 1,
                                            child: Container(
                                              padding: const EdgeInsets.all(
                                                  AppMargin.m5),
                                              alignment: Alignment.center,
                                              child: Container(
                                                width: double.infinity,
                                                height: double.infinity,
                                                decoration: BoxDecoration(
                                                    color: item.id ==
                                                            state.typeIndex
                                                        ? ColorManager.primary
                                                        : ColorManager
                                                            .transparent,
                                                    border: item.id ==
                                                            state.typeIndex
                                                        ? null
                                                        : Border.all(
                                                            width: AppSize.s1,
                                                            color: ColorManager
                                                                .black),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            RadiusValues.r5)),
                                                child:
                                                    item.id == state.typeIndex
                                                        ? const Icon(
                                                            Icons.done,
                                                            color: Colors.white,
                                                            size: AppSize.s16,
                                                          )
                                                        : null,
                                              ),
                                            )),
                                        Expanded(
                                            flex: 10,
                                            child: AutoSizeText(
                                              item.name,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: MaxLinesValues.max1,
                                              textAlign: TextAlign.right,
                                              style: getSemiBoldStyle(
                                                  color: ColorManager.black,
                                                  fontSize: FontSize.s13.sp),
                                            )),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                        ),
                        //! button
                        GestureDetector(
                          onTap: () {
                            context
                                .read<RecruitmentBloc>()
                                .add(GetNationalities(state.typeIndex));
                            Navigator.pushNamed(
                                context, Routes.nationalitiesScreenRoute);
                          },
                          child: Container(
                            margin: EdgeInsets.only(
                              top: AppSize.s1.h,
                              right: AppSize.s8.w,
                              left: AppSize.s8.w,
                            ),
                            alignment: Alignment.center,
                            height: AppSize.s50,
                            decoration: BoxDecoration(
                                color: ColorManager.primary,
                                borderRadius:
                                    BorderRadius.circular(RadiusValues.r10)),
                            width: double.infinity,
                            child: AutoSizeText(
                              "التالي",
                              overflow: TextOverflow.ellipsis,
                              maxLines: MaxLinesValues.max1,
                              textAlign: TextAlign.center,
                              style: getSemiBoldStyle(
                                  color: ColorManager.white,
                                  fontSize: FontSize.s14.sp),
                            ),
                          ),
                        ),
                      ],
                    );
                }
              }),
        ),
      ),
    );
  }
}
