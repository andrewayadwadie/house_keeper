import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../hire/presentation/bloc/hire_bloc.dart';
import '../../../transfer/presentation/bloc/transfer_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';
import '../../../../core/common_widgets/submit_button_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../bloc/recruitment_bloc.dart';
import '../widgets/summary_item_widget.dart';

class RecruitmentSummaryScreen extends StatelessWidget {
  const RecruitmentSummaryScreen(
      {super.key,
      required this.houseKeeperName,
      required this.firstName,
      required this.lastName,
      required this.cityName,
      required this.phoneNumber,
      required this.ssnNumber,
      required this.date,
      this.visaStatus,
      this.duration,
      this.housekeeperId,
      required this.serviceType});
  final String houseKeeperName;
  final String firstName;
  final String lastName;
  final String cityName;
  final String phoneNumber;
  final String ssnNumber;
  final String date;
  final bool? visaStatus;
  final int? duration;
  final String? housekeeperId;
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
          body: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                //! title
                Container(
                  margin: EdgeInsets.only(
                    bottom: AppMargin.m20,
                    top: AppSize.s2.h,
                  ),
                  alignment: Alignment.center,
                  height: 6.h,
                  width: double.infinity,
                  child: AutoSizeText(
                    "تأكيد الطلب",
                    overflow: TextOverflow.ellipsis,
                    maxLines: MaxLinesValues.max1,
                    textAlign: TextAlign.center,
                    style: getBoldStyle(
                        color: ColorManager.black, fontSize: FontSize.s16.sp),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(
                        top: AppMargin.m20,
                        right: AppMargin.m22,
                        left: AppMargin.m22,
                        bottom: AppMargin.m40),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(RadiusValues.r15)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SummaryItemWidget(
                            flex: 1,
                            title: "إسم العاملة",
                            data: houseKeeperName,
                            dataColor: ColorManager.primary),
                        serviceType == ServiceType.recruitment
                            ? SummaryItemWidget(
                                flex: 1,
                                title: "حالة التأشيرة",
                                data: visaStatus ?? false
                                    ? "تأشيرة صادرة"
                                    : "تأشيرة غير صادرة ",
                                dataColor: ColorManager.black)
                            : serviceType == ServiceType.hire
                                ? SummaryItemWidget(
                                    flex: 1,
                                    title: "فترة التعاقد",
                                    data: duration.toString(),
                                    dataColor: ColorManager.black)
                                : const SizedBox(),
                        SummaryItemWidget(
                            flex: 1,
                            title: "الاسم",
                            data: firstName,
                            dataColor: ColorManager.black),
                        SummaryItemWidget(
                            flex: 1,
                            title: "اسم العائلة ",
                            data: lastName,
                            dataColor: ColorManager.black),
                        SummaryItemWidget(
                            flex: 1,
                            title: "رقم البطاقة",
                            data: ssnNumber,
                            dataColor: ColorManager.black),
                        SummaryItemWidget(
                            flex: 1,
                            title: "تاريخ الميلاد",
                            data: date,
                            dataColor: ColorManager.black),
                        SummaryItemWidget(
                            flex: 1,
                            title: "رقم التواصل",
                            data: "+966$phoneNumber",
                            dataColor: ColorManager.black),
                        SummaryItemWidget(
                            flex: 2,
                            title: "المدينة",
                            data: cityName,
                            dataColor: ColorManager.black),
                      ],
                    ),
                  ),
                ),
                //! button
                if (serviceType == ServiceType.recruitment)
                  BlocBuilder<RecruitmentBloc, RecruitmentState>(
                    buildWhen: (previous, current) =>
                        previous.recruitmentState != current.recruitmentState,
                    builder: (context, state) {
                      return state.recruitmentState == LogintState.loading
                          ? Center(
                              child: Padding(
                                padding: EdgeInsets.only(top: 30.h),
                                child: const CustomLoadinIndicator(),
                              ),
                            )
                          : Padding(
                              padding:
                                  const EdgeInsets.only(bottom: AppPadding.p10),
                              child: SubmitButtonWidget(
                                  textWord: "تأكيد الطلب",
                                  onTapFunc: () async {
                                    context.read<RecruitmentBloc>().add(
                                        AddRecruitmentEvent(
                                            "+966$phoneNumber",
                                            visaStatus ?? false,
                                            true,
                                            date,
                                            firstName,
                                            lastName,
                                            cityName,
                                            housekeeperId ?? AppConstants.empty,
                                            AppConstants.recruitmentServiceId,
                                            context));
                                  }),
                            );
                    },
                  ),
                if (serviceType == ServiceType.hire)
                  BlocBuilder<HireBloc, HireState>(
                    buildWhen: (previous, current) =>
                        previous.hireState != current.hireState,
                    builder: (context, state) {
                      return state.hireState == LogintState.loading
                          ? Center(
                              child: Padding(
                                padding: EdgeInsets.only(top: 30.h),
                                child: const CustomLoadinIndicator(),
                              ),
                            )
                          : Padding(
                              padding:
                                  const EdgeInsets.only(bottom: AppPadding.p10),
                              child: SubmitButtonWidget(
                                  textWord: "تأكيد الطلب",
                                  onTapFunc: () async {
                                    context.read<HireBloc>().add(AddHireEvent(
                                        "+966$phoneNumber",
                                        true,
                                        duration ?? AppConstants.zero,
                                        date,
                                        firstName,
                                        lastName,
                                        cityName,
                                        housekeeperId ?? AppConstants.empty,
                                        AppConstants.hireSerrviceId,
                                        context));
                                  }),
                            );
                    },
                  ),
                if (serviceType == ServiceType.transfer)
                  BlocBuilder<TransferBloc, TransferState>(
                    buildWhen: (previous, current) =>
                        previous.transferState != current.transferState,
                    builder: (context, state) {
                      return state.transferState == LogintState.loading
                          ? Center(
                              child: Padding(
                                padding: EdgeInsets.only(top: 30.h),
                                child: const CustomLoadinIndicator(),
                              ),
                            )
                          : Padding(
                              padding:
                                  const EdgeInsets.only(bottom: AppPadding.p10),
                              child: SubmitButtonWidget(
                                  textWord: "تأكيد الطلب",
                                  onTapFunc: () async {
                                    context.read<TransferBloc>().add(
                                        AddTransferEvent(
                                            "+966$phoneNumber",
                                            true,
                                            duration ?? AppConstants.zero,
                                            date,
                                            firstName,
                                            lastName,
                                            cityName,
                                            housekeeperId ?? AppConstants.empty,
                                            AppConstants.transferServiceId,
                                            context));
                                  }),
                            );
                    },
                  ),
              ])),
    );
  }
}
