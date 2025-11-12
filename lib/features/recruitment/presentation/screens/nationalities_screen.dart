import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'recruitment_result_screen.dart';

import '../../../../core/resources/constants_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';

import 'package:sizer/sizer.dart';

import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../../domain/entities/nationalities_entity.dart';
import '../bloc/recruitment_bloc.dart';
import '../widgets/allergies_item_widget.dart';

class NationalitiesScreen extends StatelessWidget {
  const NationalitiesScreen({super.key});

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
        body: BlocBuilder<RecruitmentBloc, RecruitmentState>(
            buildWhen: (previous, current) =>
                previous.nationalitiesState != current.nationalitiesState,
            builder: (context, state) {
              switch (state.nationalitiesState) {
                case RequestState.loading:
                  return const Center(
                    child: CustomLoadinIndicator(),
                  );
                case RequestState.error:
                  return GestureDetector(
                    onTap: () {
                      context
                          .read<RecruitmentBloc>()
                          .add(GetNationalities(state.typeIndex));
                    },
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 30.h),
                        child: AutoSizeText(
                          state.nationalitiesMessage,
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
                            bottom: AppMargin.m30,
                            top: AppSize.s2.h,
                            right: AppMargin.m20),
                        alignment: Alignment.centerRight,
                        height: 5.h,
                        width: double.infinity,
                        child: AutoSizeText(
                          "الجنسيات",
                          overflow: TextOverflow.ellipsis,
                          maxLines: MaxLinesValues.max1,
                          textAlign: TextAlign.right,
                          style: getBoldStyle(
                              color: ColorManager.black,
                              fontSize: FontSize.s16.sp),
                        ),
                      ),
                      //! Nationalties
                      Expanded(
                          child: Container(
                        padding: const EdgeInsets.only(
                            right: AppPadding.p20,
                            left: AppPadding.p20,
                            bottom: AppPadding.p10),
                        child: state.nationalities!.isEmpty
                            ? Center(
                                child: AutoSizeText(
                                  "لا يوجد جنسيات فى الوقت الحالي, برجاء المحاولة فى وقت اخر",
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s12.sp),
                                  maxLines: MaxLinesValues.max3,
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              )
                            : ListView.builder(
                                itemCount: state.nationalities!.length,
                                itemBuilder: (context, index) {
                                  NationalitiesResponseEntity item =
                                      state.nationalities![index];
                                  return AllerrgiesItemWidget(
                                      onClick: () {
                                        context.read<RecruitmentBloc>().add(
                                            SelectNationalityIdEvent(state
                                                .nationalities![index]
                                                .nationalities[0]));
                                        context
                                            .read<RecruitmentBloc>()
                                            .add(GetHousekeepers(
                                              AppConstants.recruitmentServiceId,
                                              state.selectedNationalityId,
                                              state.typeIndex,
                                            ));
                                        log("request type : ${AppConstants.recruitmentServiceId}");
                                        log("nationality id : ${state.selectedNationalityId}");
                                        log("employment id : ${state.typeIndex}");
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const RecruitmentResultScreen(
                                                        serviceType: ServiceType
                                                            .recruitment)));
                                      },
                                      country: "بوبوندي",
                                      flg: ImageAssets.flag,
                                      oiginalSalary: item.oldPrice.toString(),
                                      discountSalary: item.newPrice.toString(),
                                      title: item.name,
                                      description: item.description);
                                }),
                      ))
                    ],
                  );
              }
            }),
      ),
    );
  }
}
