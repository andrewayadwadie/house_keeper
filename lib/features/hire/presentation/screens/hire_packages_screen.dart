import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/utils/enums.dart';

import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/font_manager.dart';

import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../../../recruitment/presentation/bloc/recruitment_bloc.dart';
import '../../../recruitment/presentation/screens/recruitment_result_screen.dart';
import '../../../transfer/presentation/bloc/transfer_bloc.dart';
import '../../domain/entities/custom_package_entity.dart';
import '../bloc/hire_bloc.dart';
import '../widgets/package_widget.dart';

class HirePackagesScreen extends StatelessWidget {
  const HirePackagesScreen({super.key, required this.serviceType});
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
          body: BlocBuilder<HireBloc, HireState>(
              buildWhen: (previous, current) =>
                  previous.packagesState != current.packagesState,
              builder: (context, state) {
                switch (state.packagesState) {
                  case RequestState.loading:
                    return const Center(
                      child: CustomLoadinIndicator(),
                    );
                  case RequestState.error:
                    return GestureDetector(
                      onTap: () {
                        if (serviceType == ServiceType.hire) {
                          context.read<HireBloc>().add(GetCustomPackageEvent(
                              AppConstants.hireSerrviceId));
                        } else if (serviceType == ServiceType.transfer) {
                          context.read<HireBloc>().add(GetCustomPackageEvent(
                              AppConstants.transferServiceId));
                        }
                      },
                      child: Center(
                        child: AutoSizeText(
                          state.packagesMessage,
                          style: getSemiBoldStyle(
                              color: ColorManager.black,
                              fontSize: FontSize.s12.sp),
                          maxLines: MaxLinesValues.max3,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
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
                            "باقات التأجير",
                            overflow: TextOverflow.ellipsis,
                            maxLines: MaxLinesValues.max1,
                            textAlign: TextAlign.right,
                            style: getBoldStyle(
                                color: ColorManager.black,
                                fontSize: FontSize.s16.sp),
                          ),
                        ),
                        //! Packages
                        Expanded(
                            child: Container(
                          padding: const EdgeInsets.only(
                              right: AppPadding.p20,
                              left: AppPadding.p20,
                              bottom: AppPadding.p10),
                          child: state.packages!.isEmpty
                              ? Center(
                                  child: AutoSizeText(
                                    "لا يوجد باقات فى الوقت الحالي, برجاء المحاولة فى وقت اخر",
                                    style: getSemiBoldStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s12.sp),
                                    maxLines: MaxLinesValues.max3,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: state.packages!.length,
                                  itemBuilder: (context, index) {
                                    CustomPackageEntity item =
                                        state.packages![index];
                                    return PackageItemWidget(
                                        onClick: () {
                                          if (serviceType == ServiceType.hire) {
                                            context
                                                .read<HireBloc>()
                                                .add(SelectPackage(item.id));
                                            context.read<RecruitmentBloc>().add(
                                                GetHousekeepers(
                                                    AppConstants.hireSerrviceId,
                                                    item.nationalities
                                                            .isNotEmpty
                                                        ? item.nationalities[0]
                                                        : AppConstants.empty,
                                                    AppConstants.empty));
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        RecruitmentResultScreen(
                                                            serviceType:
                                                                serviceType)));
                                          } else if (serviceType ==
                                              ServiceType.transfer) {
                                            context.read<TransferBloc>().add(
                                                SelectTransferPackage(item.id));
                                            context.read<RecruitmentBloc>().add(
                                                GetHousekeepers(
                                                    AppConstants
                                                        .transferServiceId,
                                                    item.nationalities
                                                            .isNotEmpty
                                                        ? item.nationalities[0]
                                                        : AppConstants.empty,
                                                    AppConstants.empty));
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        RecruitmentResultScreen(
                                                            serviceType:
                                                                serviceType)));
                                          }
                                        },
                                        flg: ImageAssets.lady,
                                        discountSalary:
                                            item.newPrice.toString(),
                                        title: item.name,
                                        description: item.description);
                                  }),
                        ))
                      ],
                    );
                }
              })),
    );
  }
}
