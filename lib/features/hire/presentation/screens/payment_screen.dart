import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:edfapg_sdk/edfapg_sdk.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/app/constants.dart';
import 'package:motion_toast/motion_toast.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/routes_manager.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/utils/enums.dart';

import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/submit_button_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../../../transfer/domain/entities/transfer_response_entity.dart';
import '../../domain/entities/hire_response_entity.dart';
import '../bloc/hire_bloc.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen(
      {super.key,
      this.hireResponse,
      this.transferResponse,
      required this.serviceType,
      required this.firstName,
      required this.lastName,
      required this.date,
      required this.cityname,
      required this.phoneNumber});
  final HireResponseEntity? hireResponse;
  final TransferResponseEntity? transferResponse;
  final ServiceType serviceType;
  final String firstName;
  final String lastName;
  final String date;
  final String cityname;
  final String phoneNumber;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentWay way = PaymentWay.idle;

  @override
  Widget build(BuildContext context) {
    if (widget.serviceType == ServiceType.hire) {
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
              title: AutoSizeText(
                "طريقة الدفع",
                overflow: TextOverflow.ellipsis,
                maxLines: MaxLinesValues.max1,
                textAlign: TextAlign.center,
                style: getMediumStyle(
                    color: ColorManager.black, fontSize: FontSize.s14.sp),
              ),
            ),
            body: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.max,
                children: <Widget>[
                  //! title
                  Container(
                    margin: EdgeInsets.only(
                      bottom: AppMargin.m5,
                      top: AppSize.s4.h,
                    ),
                    padding: const EdgeInsets.only(
                      right: AppMargin.m20,
                    ),
                    alignment: Alignment.centerRight,
                    height: 6.h,
                    width: double.infinity,
                    child: AutoSizeText(
                      "اختر وسيلة الدفع ",
                      overflow: TextOverflow.ellipsis,
                      maxLines: MaxLinesValues.max1,
                      textAlign: TextAlign.center,
                      style: getBoldStyle(
                          color: ColorManager.black, fontSize: FontSize.s15.sp),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                      right: AppMargin.m22,
                      left: AppMargin.m22,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(RadiusValues.r15)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                            onTap: () {
                              setState(() {
                                way = PaymentWay.credit;
                              });
                            },
                            child: Container(
                              width: double.infinity,
                              height: 6.h,
                              padding: const EdgeInsets.symmetric(
                                  vertical: AppPadding.p10,
                                  horizontal: AppPadding.p10),
                              margin:
                                  const EdgeInsets.only(bottom: AppMargin.m16),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius.circular(RadiusValues.r10)),
                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Container(
                                        padding:
                                            const EdgeInsets.all(AppMargin.m5),
                                        alignment: Alignment.center,
                                        child: Container(
                                          width: double.infinity,
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                              color: way == PaymentWay.credit
                                                  ? Colors.green
                                                  : ColorManager.transparent,
                                              border: way != PaymentWay.credit
                                                  ? Border.all(
                                                      width: AppSize.s1,
                                                      color: ColorManager.black)
                                                  : null,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      RadiusValues.r5)),
                                          child: const Icon(
                                            Icons.done,
                                            color: Colors.white,
                                            size: AppSize.s16,
                                          ),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 14,
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: AppMargin.m10),
                                        child: AutoSizeText(
                                          "بطاقة ائتمان",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: MaxLinesValues.max1,
                                          textAlign: TextAlign.right,
                                          style: getSemiBoldStyle(
                                              color: ColorManager.black,
                                              fontSize: FontSize.s13.sp),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 3,
                                      child: SvgPicture.asset(
                                        ImageAssets.creditIcon,
                                        width: 2.7.w,
                                        height: 2.7.h,
                                        fit: BoxFit.contain,
                                      )),
                                ],
                              ),
                            )),
                        GestureDetector(
                            onTap: () {
                              setState(() {
                                way = PaymentWay.apple;
                              });
                            },
                            child: Container(
                              width: double.infinity,
                              height: 6.h,
                              padding: const EdgeInsets.symmetric(
                                  vertical: AppPadding.p10,
                                  horizontal: AppPadding.p10),
                              margin:
                                  const EdgeInsets.only(bottom: AppMargin.m16),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius.circular(RadiusValues.r10)),
                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Container(
                                        padding:
                                            const EdgeInsets.all(AppMargin.m5),
                                        alignment: Alignment.center,
                                        child: Container(
                                          width: double.infinity,
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                              color: way == PaymentWay.apple
                                                  ? Colors.green
                                                  : ColorManager.transparent,
                                              border: way != PaymentWay.apple
                                                  ? Border.all(
                                                      width: AppSize.s1,
                                                      color: ColorManager.black)
                                                  : null,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      RadiusValues.r5)),
                                          child: const Icon(
                                            Icons.done,
                                            color: Colors.white,
                                            size: AppSize.s16,
                                          ),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 14,
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: AppMargin.m10),
                                        child: AutoSizeText(
                                          "ابل باي",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: MaxLinesValues.max1,
                                          textAlign: TextAlign.right,
                                          style: getSemiBoldStyle(
                                              color: ColorManager.black,
                                              fontSize: FontSize.s13.sp),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 3,
                                      child: SvgPicture.asset(
                                        ImageAssets.applePayIcon,
                                        width: 2.7.w,
                                        height: 2.7.h,
                                        fit: BoxFit.contain,
                                      )),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                  //! order details
                  Container(
                    margin: EdgeInsets.only(
                      bottom: AppMargin.m5,
                      top: AppSize.s2.h,
                    ),
                    padding: const EdgeInsets.only(
                      right: AppMargin.m20,
                    ),
                    alignment: Alignment.centerRight,
                    height: 6.h,
                    width: double.infinity,
                    child: AutoSizeText(
                      "تفاصيل الطلب",
                      overflow: TextOverflow.ellipsis,
                      maxLines: MaxLinesValues.max1,
                      textAlign: TextAlign.center,
                      style: getBoldStyle(
                          color: ColorManager.black, fontSize: FontSize.s15.sp),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        right: AppMargin.m22,
                        left: AppMargin.m22,
                        bottom: AppMargin.m40),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(RadiusValues.r15)),
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(
                            top: AppSize.s2.h,
                          ),
                          padding: const EdgeInsets.only(
                            right: AppMargin.m20,
                          ),
                          height: 4.h,
                          width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AutoSizeText(
                                  "${widget.hireResponse!.housekeeperDetail.salary} ريال",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.left,
                                  textDirection: TextDirection.rtl,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.hireResponse!.employmentType,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.right,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: AppSize.s2.h,
                          ),
                          padding: const EdgeInsets.only(
                            right: AppMargin.m20,
                          ),
                          height: 4.h,
                          width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AutoSizeText(
                                  "${double.parse((widget.hireResponse!.taxAmount ?? "0.0"))} ريال",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.left,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  "ضريبة القيمة المضافة",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.right,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: AppSize.s30,
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: AppSize.s2.h,
                          ),
                          padding: const EdgeInsets.only(
                            right: AppMargin.m20,
                          ),
                          height: 4.h,
                          width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AutoSizeText(
                                  "${widget.hireResponse!.housekeeperDetail.salary + double.parse((widget.hireResponse!.taxAmount ?? "0.0"))} ريال",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.left,
                                  textDirection: TextDirection.rtl,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  "المجموع",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.right,
                                  style: getBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s15.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  //! button

                  Padding(
                    padding: const EdgeInsets.only(bottom: AppPadding.p10),
                    child: SubmitButtonWidget(
                        color: way == PaymentWay.idle
                            ? ColorManager.lightGrey
                            : ColorManager.primary,
                        textWord: "ادفع",
                        onTapFunc: way == PaymentWay.credit
                            ? () async {
                                String email = await CachHelper.getData(
                                    key: Constants.prefsUseremail);
                                if (!context.mounted) return;
                                final order = EdfaPgSaleOrder(
                                    id: widget.hireResponse!.orderId,
                                    description:
                                        widget.hireResponse!.employmentType,
                                    currency: "SAR",
                                    amount: widget.hireResponse!
                                                    .housekeeperDetail.salary !=
                                                0 ||
                                            widget.hireResponse!
                                                    .housekeeperDetail.salary !=
                                                0.0
                                        ? (widget.hireResponse!
                                                .housekeeperDetail.salary +
                                            double.parse((widget
                                                    .hireResponse!.taxAmount ??
                                                "0.0")))
                                        : 1.00);
                                final payer = EdfaPgPayer(
                                  firstName: widget.lastName,
                                  lastName: widget.firstName,
                                  address: widget.cityname,
                                  country: "SA",
                                  city: widget.cityname,
                                  zip: "123768",
                                  email: email,
                                  phone: widget.phoneNumber,
                                  ip: "66.249.64.248",
                                );

                                EdfaCardPay()
                                    .setOrder(order)
                                    .setPayer(payer)
                                    .onTransactionSuccess((response) {
                                  Navigator.pushReplacementNamed(
                                      context, Routes.recruitmentSuccesstRoute);
                                  log("onTransactionSuccess.response ===> ${response.toString()}");
                                }).onTransactionFailure((response) {
                                  MotionToast.warning(
                                    title: Text(
                                      "Warning",
                                      style: getBoldStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    description: Text(
                                      "${response.declineReason}",
                                      style: getMediumStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    animationType: AnimationType.fromBottom,
                                    position: MotionToastPosition.center,
                                  ).show(context);
                                  log("onTransactionFailure.response ===> ${response.toString()}");
                                }).onError((error) {
                                  MotionToast.error(
                                    title: Text(
                                      "Warning",
                                      style: getBoldStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    description: Text(
                                      "${error.declineReason}",
                                      style: getMediumStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    animationType: AnimationType.fromBottom,
                                    position: MotionToastPosition.center,
                                  ).show(context);
                                  log("onError.response ===> ${error.toString()}");
                                }).initialize(context);
                              }
                            : way == PaymentWay.apple
                                ? () async {
                                    String email = await CachHelper.getData(
                                        key: Constants.prefsUseremail);
                                    if (!context.mounted) return;
                                    final order = EdfaPgSaleOrder(
                                        id: widget.hireResponse!.orderId,
                                        description:
                                            widget.hireResponse!.employmentType,
                                        currency: "SAR",
                                        amount: widget
                                                        .hireResponse!
                                                        .housekeeperDetail
                                                        .salary !=
                                                    0 ||
                                                widget
                                                        .hireResponse!
                                                        .housekeeperDetail
                                                        .salary !=
                                                    0.0
                                            ? (widget.hireResponse!
                                                    .housekeeperDetail.salary +
                                                double.parse((widget
                                                        .hireResponse!
                                                        .taxAmount ??
                                                    "0.0")))
                                            : 1.00);
                                    final payer = EdfaPgPayer(
                                      firstName: widget.lastName,
                                      lastName: widget.firstName,
                                      address: widget.cityname,
                                      country: "SA",
                                      city: widget.cityname,
                                      zip: "123768",
                                      email: email,
                                      phone: widget.phoneNumber,
                                      ip: "66.249.64.248",
                                    );

                                    EdfaApplePay()
                                        .setOrder(order)
                                        .setPayer(payer)
                                        .setApplePayMerchantID(
                                            AppConstants.applePayMerchantId)
                                        .onTransactionSuccess((response) {
                                      Navigator.pushReplacementNamed(context,
                                          Routes.recruitmentSuccesstRoute);
                                      log("onTransactionSuccess.response ===> ${response.toString()}");
                                    }).onTransactionFailure((response) {
                                      MotionToast.warning(
                                        title: Text(
                                          "Warning",
                                          style: getBoldStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        description: Text(
                                          "$response",
                                          style: getMediumStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        animationType: AnimationType.fromBottom,
                                        position: MotionToastPosition.center,
                                      ).show(context);
                                      log("onTransactionFailure.response ===> ${response.toString()}");
                                    }).onError((error) {
                                      MotionToast.error(
                                        title: Text(
                                          "Warning",
                                          style: getBoldStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        description: Text(
                                          "$error",
                                          style: getMediumStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        animationType: AnimationType.fromBottom,
                                        position: MotionToastPosition.center,
                                      ).show(context);
                                      log("onError.response ===> ${error.toString()}");
                                    }).initialize(context);
                                  }
                                : () {
                                    context.read<HireBloc>().showToast(
                                        context, "أختر طريقة للدفع ");
                                  }),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                ])),
      );
    } else if (widget.serviceType == ServiceType.transfer) {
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
              title: AutoSizeText(
                "طريقة الدفع",
                overflow: TextOverflow.ellipsis,
                maxLines: MaxLinesValues.max1,
                textAlign: TextAlign.center,
                style: getMediumStyle(
                    color: ColorManager.black, fontSize: FontSize.s14.sp),
              ),
            ),
            body: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.max,
                children: <Widget>[
                  //! title
                  Container(
                    margin: EdgeInsets.only(
                      bottom: AppMargin.m5,
                      top: AppSize.s4.h,
                    ),
                    padding: const EdgeInsets.only(
                      right: AppMargin.m20,
                    ),
                    alignment: Alignment.centerRight,
                    height: 6.h,
                    width: double.infinity,
                    child: AutoSizeText(
                      "اختر وسيلة الدفع ",
                      overflow: TextOverflow.ellipsis,
                      maxLines: MaxLinesValues.max1,
                      textAlign: TextAlign.center,
                      style: getBoldStyle(
                          color: ColorManager.black, fontSize: FontSize.s15.sp),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                      right: AppMargin.m22,
                      left: AppMargin.m22,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(RadiusValues.r15)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                            onTap: () {
                              setState(() {
                                way = PaymentWay.credit;
                              });
                            },
                            child: Container(
                              width: double.infinity,
                              height: 6.h,
                              padding: const EdgeInsets.symmetric(
                                  vertical: AppPadding.p10,
                                  horizontal: AppPadding.p10),
                              margin:
                                  const EdgeInsets.only(bottom: AppMargin.m16),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius.circular(RadiusValues.r10)),
                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Container(
                                        padding:
                                            const EdgeInsets.all(AppMargin.m5),
                                        alignment: Alignment.center,
                                        child: Container(
                                          width: double.infinity,
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                              color: way == PaymentWay.credit
                                                  ? Colors.green
                                                  : ColorManager.transparent,
                                              border: way != PaymentWay.credit
                                                  ? Border.all(
                                                      width: AppSize.s1,
                                                      color: ColorManager.black)
                                                  : null,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      RadiusValues.r5)),
                                          child: const Icon(
                                            Icons.done,
                                            color: Colors.white,
                                            size: AppSize.s16,
                                          ),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 14,
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: AppMargin.m10),
                                        child: AutoSizeText(
                                          "بطاقة ائتمان",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: MaxLinesValues.max1,
                                          textAlign: TextAlign.right,
                                          style: getSemiBoldStyle(
                                              color: ColorManager.black,
                                              fontSize: FontSize.s13.sp),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 3,
                                      child: SvgPicture.asset(
                                        ImageAssets.creditIcon,
                                        width: 2.7.w,
                                        height: 2.7.h,
                                        fit: BoxFit.contain,
                                      )),
                                ],
                              ),
                            )),
                        GestureDetector(
                            onTap: () {
                              setState(() {
                                way = PaymentWay.apple;
                              });
                            },
                            child: Container(
                              width: double.infinity,
                              height: 6.h,
                              padding: const EdgeInsets.symmetric(
                                  vertical: AppPadding.p10,
                                  horizontal: AppPadding.p10),
                              margin:
                                  const EdgeInsets.only(bottom: AppMargin.m16),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius.circular(RadiusValues.r10)),
                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Container(
                                        padding:
                                            const EdgeInsets.all(AppMargin.m5),
                                        alignment: Alignment.center,
                                        child: Container(
                                          width: double.infinity,
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                              color: way == PaymentWay.apple
                                                  ? Colors.green
                                                  : ColorManager.transparent,
                                              border: way != PaymentWay.apple
                                                  ? Border.all(
                                                      width: AppSize.s1,
                                                      color: ColorManager.black)
                                                  : null,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      RadiusValues.r5)),
                                          child: const Icon(
                                            Icons.done,
                                            color: Colors.white,
                                            size: AppSize.s16,
                                          ),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 14,
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: AppMargin.m10),
                                        child: AutoSizeText(
                                          "ابل باي",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: MaxLinesValues.max1,
                                          textAlign: TextAlign.right,
                                          style: getSemiBoldStyle(
                                              color: ColorManager.black,
                                              fontSize: FontSize.s13.sp),
                                        ),
                                      )),
                                  Expanded(
                                      flex: 3,
                                      child: SvgPicture.asset(
                                        ImageAssets.applePayIcon,
                                        width: 2.7.w,
                                        height: 2.7.h,
                                        fit: BoxFit.contain,
                                      )),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                  //! order details
                  Container(
                    margin: EdgeInsets.only(
                      bottom: AppMargin.m5,
                      top: AppSize.s2.h,
                    ),
                    padding: const EdgeInsets.only(
                      right: AppMargin.m20,
                    ),
                    alignment: Alignment.centerRight,
                    height: 6.h,
                    width: double.infinity,
                    child: AutoSizeText(
                      "تفاصيل الطلب",
                      overflow: TextOverflow.ellipsis,
                      maxLines: MaxLinesValues.max1,
                      textAlign: TextAlign.center,
                      style: getBoldStyle(
                          color: ColorManager.black, fontSize: FontSize.s15.sp),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        right: AppMargin.m22,
                        left: AppMargin.m22,
                        bottom: AppMargin.m40),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(RadiusValues.r15)),
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(
                            top: AppSize.s2.h,
                          ),
                          padding: const EdgeInsets.only(
                            right: AppMargin.m20,
                          ),
                          height: 4.h,
                          width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AutoSizeText(
                                  "${widget.transferResponse!.housekeeperDetail.salary} ريال",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.left,
                                  textDirection: TextDirection.rtl,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.transferResponse!.employmentType,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.right,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: AppSize.s2.h,
                          ),
                          padding: const EdgeInsets.only(
                            right: AppMargin.m20,
                          ),
                          height: 4.h,
                          width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AutoSizeText(
                                  "${double.parse((widget.transferResponse!.taxAmount))} ريال",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.left,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  "ضريبة القيمة المضافة",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.right,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: AppSize.s30,
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: AppSize.s2.h,
                          ),
                          padding: const EdgeInsets.only(
                            right: AppMargin.m20,
                          ),
                          height: 4.h,
                          width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AutoSizeText(
                                  "${widget.transferResponse!.housekeeperDetail.salary + double.parse((widget.transferResponse!.taxAmount))} ريال",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.left,
                                  textDirection: TextDirection.rtl,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14.sp),
                                ),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  "المجموع",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: MaxLinesValues.max1,
                                  textAlign: TextAlign.right,
                                  style: getBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s15.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  //! button

                  Padding(
                    padding: const EdgeInsets.only(bottom: AppPadding.p10),
                    child: SubmitButtonWidget(
                        color: way == PaymentWay.idle
                            ? ColorManager.lightGrey
                            : ColorManager.primary,
                        textWord: "ادفع",
                        onTapFunc: way == PaymentWay.credit
                            ? () async {
                                String email = await CachHelper.getData(
                                    key: Constants.prefsUseremail);
                                if (!context.mounted) return;
                                final order = EdfaPgSaleOrder(
                                    id: widget.transferResponse!.orderId,
                                    description:
                                        widget.transferResponse!.employmentType,
                                    currency: "SAR",
                                    amount: widget.transferResponse!
                                                    .housekeeperDetail.salary !=
                                                0 ||
                                            widget.transferResponse!
                                                    .housekeeperDetail.salary !=
                                                0.0
                                        ? (widget.transferResponse!
                                                .housekeeperDetail.salary +
                                            double.parse((widget
                                                .transferResponse!.taxAmount)))
                                        : 1.00);
                                final payer = EdfaPgPayer(
                                  firstName: widget.lastName,
                                  lastName: widget.firstName,
                                  address: widget.cityname,
                                  country: "SA",
                                  city: widget.cityname,
                                  zip: "123768",
                                  email: email,
                                  phone: widget.phoneNumber,
                                  ip: "66.249.64.248",
                                );

                                EdfaCardPay()
                                    .setOrder(order)
                                    .setPayer(payer)
                                    .onTransactionSuccess((response) {
                                  Navigator.pushReplacementNamed(
                                      context, Routes.recruitmentSuccesstRoute);
                                  log("onTransactionSuccess.response ===> ${response.toString()}");
                                }).onTransactionFailure((response) {
                                  MotionToast.warning(
                                    title: Text(
                                      "Warning",
                                      style: getBoldStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    description: Text(
                                      "${response.declineReason}",
                                      style: getMediumStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    animationType: AnimationType.fromBottom,
                                    position: MotionToastPosition.center,
                                  ).show(context);
                                  log("onTransactionFailure.response ===> ${response.toString()}");
                                }).onError((error) {
                                  MotionToast.error(
                                    title: Text(
                                      "Warning",
                                      style: getBoldStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    description: Text(
                                      "${error.declineReason}",
                                      style: getMediumStyle(
                                          color: Colors.white,
                                          fontSize: FontSize.s12.sp),
                                    ),
                                    animationType: AnimationType.fromBottom,
                                    position: MotionToastPosition.center,
                                  ).show(context);
                                  log("onError.response ===> ${error.toString()}");
                                }).initialize(context);
                              }
                            : way == PaymentWay.apple
                                ? () async {
                                    String email = await CachHelper.getData(
                                        key: Constants.prefsUseremail);
                                    if (!context.mounted) return;
                                    final order = EdfaPgSaleOrder(
                                        id: widget.transferResponse!.orderId,
                                        description: widget
                                            .transferResponse!.employmentType,
                                        currency: "SAR",
                                        amount: widget
                                                        .transferResponse!
                                                        .housekeeperDetail
                                                        .salary !=
                                                    0 ||
                                                widget
                                                        .transferResponse!
                                                        .housekeeperDetail
                                                        .salary !=
                                                    0.0
                                            ? (widget.transferResponse!
                                                    .housekeeperDetail.salary +
                                                double.parse((widget
                                                    .transferResponse!
                                                    .taxAmount)))
                                            : 1.00);
                                    final payer = EdfaPgPayer(
                                      firstName: widget.lastName,
                                      lastName: widget.firstName,
                                      address: widget.cityname,
                                      country: "SA",
                                      city: widget.cityname,
                                      zip: "123768",
                                      email: email,
                                      phone: widget.phoneNumber,
                                      ip: "66.249.64.248",
                                    );

                                    EdfaApplePay()
                                        .setOrder(order)
                                        .setPayer(payer)
                                        .setApplePayMerchantID(
                                            AppConstants.applePayMerchantId)
                                        .onTransactionSuccess((response) {
                                      Navigator.pushReplacementNamed(context,
                                          Routes.recruitmentSuccesstRoute);
                                      log("onTransactionSuccess.response ===> ${response.toString()}");
                                    }).onTransactionFailure((response) {
                                      MotionToast.warning(
                                        title: Text(
                                          "Warning",
                                          style: getBoldStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        description: Text(
                                          "$response",
                                          style: getMediumStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        animationType: AnimationType.fromBottom,
                                        position: MotionToastPosition.center,
                                      ).show(context);
                                      log("onTransactionFailure.response ===> ${response.toString()}");
                                    }).onError((error) {
                                      MotionToast.error(
                                        title: Text(
                                          "Warning",
                                          style: getBoldStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        description: Text(
                                          "$error",
                                          style: getMediumStyle(
                                              color: Colors.white,
                                              fontSize: FontSize.s12.sp),
                                        ),
                                        animationType: AnimationType.fromBottom,
                                        position: MotionToastPosition.center,
                                      ).show(context);
                                      log("onError.response ===> ${error.toString()}");
                                    }).initialize(context);
                                  }
                                : () {
                                    context.read<HireBloc>().showToast(
                                        context, "أختر طريقة للدفع ");
                                  }),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                ])),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          title: const Text(AppConstants.noRouteFound),
        ),
        body: const Center(child: Text(AppConstants.noRouteFound)),
      );
    }
  }

  @override
  void dispose() {
    way = PaymentWay.idle;

    super.dispose();
  }
}
