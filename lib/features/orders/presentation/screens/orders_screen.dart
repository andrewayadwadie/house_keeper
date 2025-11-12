// ignore_for_file: must_be_immutable

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:house_keeper/core/utils/enums.dart';

import 'package:sizer/sizer.dart';

import '../../../../core/app/constants.dart';
import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/services_locator.dart';
import '../../domain/entities/requests_entity.dart';
import '../bloc/orders_bloc.dart';

class OrderScreen extends StatelessWidget {
  OrderScreen({super.key});
  String userId = CachHelper.getData(key: Constants.prefsUserId);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrdersBloc>(
      create: (context) => sl<OrdersBloc>()..add(GetRequestsEvent(userId)),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: ColorManager.lightBackgroundd,
          body: SingleChildScrollView(
            child:
                BlocBuilder<OrdersBloc, OrdersState>(builder: (context, state) {
              switch (state.requestsState) {
                case RequestState.loaded:
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.max,
                    children: <Widget>[
                      //! AppBar
                      Container(
                        width: double.infinity,
                        height: 10.h,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                //                   <--- right side
                                color:
                                    ColorManager.primary.withValues(alpha: 0.2),
                                width: AppSize.s2,
                              ),
                            )),
                        padding: const EdgeInsets.only(left: AppPadding.p10),
                        margin: const EdgeInsets.only(bottom: AppMargin.m20),
                        child: Row(
                          children: [
                            const Expanded(
                              child: SizedBox(),
                            ),
                            Expanded(
                              child: AutoSizeText(
                                "الطلبات",
                                textAlign: TextAlign.center,
                                style: getMediumStyle(
                                    color: ColorManager.black,
                                    fontSize: FontSize.s16.sp),
                              ),
                            ),
                            Expanded(
                              child: SvgPicture.asset(
                                ImageAssets.homeLogo,
                                width: 10.w,
                                height: 12.h,
                              ),
                            ),
                          ],
                        ),
                      ),
                      //! body
                      Container(
                        margin: const EdgeInsets.only(
                            right: AppMargin.m20, bottom: AppMargin.m5),
                        alignment: Alignment.centerRight,
                        height: 7.h,
                        width: double.infinity,
                        child: AutoSizeText(
                          "الطلبات الحالية",
                          style: getSemiBoldStyle(
                              color: ColorManager.black,
                              fontSize: FontSize.s14.sp),
                        ),
                      ),
                      SizedBox(
                        height: 68.h,
                        child: ListView.builder(
                            itemCount: state.requests!.length,
                            itemBuilder: (context, index) {
                              RequestsResponseEntity item =
                                  state.requests![index];
                              return Container(
                                width: double.infinity,
                                height: 35.h,
                                margin: const EdgeInsets.only(
                                    right: AppMargin.m20,
                                    left: AppMargin.m20,
                                    bottom: AppMargin.m20),
                                padding: const EdgeInsets.symmetric(
                                    vertical: AppPadding.p30,
                                    horizontal: AppPadding.p20),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(
                                        RadiusValues.r10)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          child: AutoSizeText(
                                            "حالة الطلب : ${item.statusDetail!.status}",
                                            textDirection: TextDirection.rtl,
                                            style: getMediumStyle(
                                                color: ColorManager.black,
                                                fontSize: FontSize.s12.sp),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: MaxLinesValues.max1,
                                          ),
                                        )),
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          child: AutoSizeText(
                                            "نوع الطلب : ${item.employmentType}",
                                            textDirection: TextDirection.rtl,
                                            style: getMediumStyle(
                                                color: ColorManager.black,
                                                fontSize: FontSize.s12.sp),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: MaxLinesValues.max1,
                                          ),
                                        )),
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          child: AutoSizeText(
                                            "الفترة الزمنية : ${item.duration}",
                                            textDirection: TextDirection.rtl,
                                            style: getMediumStyle(
                                                color: ColorManager.black,
                                                fontSize: FontSize.s12.sp),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: MaxLinesValues.max1,
                                          ),
                                        )),
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          child: AutoSizeText(
                                            "إسم العاملة : ${item.housekeeperDetail!.name}",
                                            textDirection: TextDirection.rtl,
                                            style: getMediumStyle(
                                                color: ColorManager.black,
                                                fontSize: FontSize.s12.sp),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: MaxLinesValues.max1,
                                          ),
                                        )),
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          child: AutoSizeText(
                                            "نوع الخدمة : ${item.housekeeperDetail!.employmentTypeDetail!.name}",
                                            textDirection: TextDirection.rtl,
                                            style: getMediumStyle(
                                                color: ColorManager.black,
                                                fontSize: FontSize.s12.sp),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: MaxLinesValues.max1,
                                          ),
                                        )),
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          child: AutoSizeText(
                                            "العنوان : ${item.requesterCity}",
                                            textDirection: TextDirection.rtl,
                                            style: getMediumStyle(
                                                color: ColorManager.black,
                                                fontSize: FontSize.s12.sp),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: MaxLinesValues.max1,
                                          ),
                                        )),
                                    /*
                                    Expanded(
                                        flex: 2,
                                        child: Container(
                                          alignment: Alignment.centerRight,
                                          width: double.infinity,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Container(
                                                  alignment: Alignment.center,
                                                  width: 20.w,
                                                  height: 4.5.h,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              RadiusValues.r10),
                                                      color: ColorManager
                                                          .primary
                                                          .withValue( alpha:0.2)),
                                                  child: AutoSizeText(
                                                    "الغاء",
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    style: getSemiBoldStyle(
                                                        color: ColorManager
                                                            .primary,
                                                        fontSize:
                                                            FontSize.s12.sp),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines:
                                                        MaxLinesValues.max1,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: AppSize.s8,
                                                ),
                                                Container(
                                                  alignment: Alignment.center,
                                                  width: 25.w,
                                                  height: 4.5.h,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              RadiusValues.r10),
                                                      color: ColorManager
                                                          .primary
                                                          .withValue( alpha:0.2)),
                                                  child: AutoSizeText(
                                                    "تغير الوقت",
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    style: getSemiBoldStyle(
                                                        color: ColorManager
                                                            .primary,
                                                        fontSize:
                                                            FontSize.s12.sp),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines:
                                                        MaxLinesValues.max1,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: AppSize.s8,
                                                ),
                                                Container(
                                                  alignment: Alignment.center,
                                                  width: 28.w,
                                                  height: 4.5.h,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              RadiusValues.r10),
                                                      color: ColorManager
                                                          .primary
                                                          .withValue( alpha:0.2)),
                                                  child: AutoSizeText(
                                                    "عرض التفاصيل",
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    style: getSemiBoldStyle(
                                                        color: ColorManager
                                                            .primary,
                                                        fontSize:
                                                            FontSize.s12.sp),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines:
                                                        MaxLinesValues.max1,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )),
                                        */
                                  ],
                                ),
                              );
                            }),
                      )
                    ],
                  );
                case RequestState.loading:
                  return const Center(
                    child: CustomLoadinIndicator(),
                  );
                case RequestState.error:
                  return GestureDetector(
                    onTap: () {
                      context.read<OrdersBloc>().add(GetRequestsEvent(userId));
                    },
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 30.h),
                        child: AutoSizeText(
                          state.requestsMessage,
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
              }
            }),
          ),
        ),
      ),
    );
  }
}
