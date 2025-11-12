// ignore_for_file: must_be_immutable

import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:house_keeper/core/resources/constants_manager.dart';
import 'package:house_keeper/features/recruitment/presentation/screens/summary_screen.dart';

import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/submit_button_widget.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../authentication/presentation/widgets/custom_text_form_field_widget.dart';
import '../../../authentication/presentation/widgets/date_text_form_field_widget.dart';
import '../../../authentication/presentation/widgets/phone_text_form_field_widget.dart';
import '../../../hire/presentation/bloc/hire_bloc.dart';
import '../../../transfer/presentation/bloc/transfer_bloc.dart';
import '../bloc/recruitment_bloc.dart';
import '../widgets/visa_status_widget.dart';

class RecruitmentSubmitionScreen extends StatelessWidget {
  RecruitmentSubmitionScreen(
      {super.key,
      required this.housekeeperName,
      this.housekeeperId,
      required this.serviceType});
  final GlobalKey<FormState> _formKey = GlobalKey();
  final _firstNameNode = FocusNode();
  final _lastNameFocusNode = FocusNode();
  final _ssnNumberFocusNode = FocusNode();
  final _phoneNumberFocusNode = FocusNode();
  final _cityNameFocusNode = FocusNode();
  final _durationFocusNode = FocusNode();
  String _firstName = "";
  String _ssnNumber = "";
  String _lastName = "";
  String _phoneNumber = "";
  String _cityName = "";
  String _duration = "";
  final String? housekeeperName;
  final String? housekeeperId;
  final ServiceType serviceType;
  void _removeFocus(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (serviceType) {
      case ServiceType.recruitment:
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
                      previous.nationalitiesState !=
                          current.nationalitiesState ||
                      previous.date != current.date ||
                      previous.visaStatus != current.visaStatus,
                  builder: (context, state) {
                    return Column(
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
                            height: 5.h,
                            width: double.infinity,
                            child: AutoSizeText(
                              "بياناتك التعاقد  - استقدام",
                              overflow: TextOverflow.ellipsis,
                              maxLines: MaxLinesValues.max1,
                              textAlign: TextAlign.center,
                              style: getBoldStyle(
                                  color: ColorManager.black,
                                  fontSize: FontSize.s16.sp),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(
                                  top: AppMargin.m20,
                                  right: AppMargin.m22,
                                  left: AppMargin.m22),
                              child: SingleChildScrollView(
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      //! housekeeper Nname
                                      Container(
                                        alignment: Alignment.center,
                                        height: 6.h,
                                        decoration: BoxDecoration(
                                            color: ColorManager.white,
                                            borderRadius: BorderRadius.circular(
                                                RadiusValues.r16)),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: 13,
                                              child: Container(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right:
                                                              AppPadding.p14),
                                                  child: AutoSizeText(
                                                    housekeeperName ?? "",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    style: getSemiBoldStyle(
                                                        color: ColorManager
                                                            .primary,
                                                        fontSize:
                                                            FontSize.s12.sp),
                                                  )),
                                            ),
                                            Expanded(
                                              flex: 6,
                                              child: Container(
                                                alignment: Alignment.center,
                                                margin: const EdgeInsets.only(
                                                    top: AppMargin.m16,
                                                    bottom: AppMargin.m16),
                                                width: 70,
                                                decoration: BoxDecoration(
                                                    border: Border(
                                                        left: BorderSide(
                                                            color: ColorManager
                                                                .lightGrey
                                                                .withValues(
                                                                    alpha: 0.5),
                                                            width:
                                                                AppSize.s2))),
                                                child: AutoSizeText(
                                                  "إسم العاملة ",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: getSemiBoldStyle(
                                                      color: ColorManager.black,
                                                      fontSize:
                                                          FontSize.s12.sp),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: AppSize.s30),

                                      //! visa status
                                      GestureDetector(
                                        onTap: () async {
                                          final result =
                                              await showModalBottomSheet(
                                            context: context,
                                            backgroundColor: Colors
                                                .transparent, // Important for the radius
                                            isScrollControlled: true,
                                            builder: (context) {
                                              return const VisaStatusBottomSheet();
                                            },
                                          );
                                          if (!context.mounted) return;
                                          if (result != null) {
                                            context.read<RecruitmentBloc>().add(
                                                SelectVisaStatusEvent(result));
                                          }
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          height: 6.h,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      RadiusValues.r16)),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right:
                                                                AppPadding.p14),
                                                    child: Icon(
                                                      Icons
                                                          .arrow_drop_down_rounded,
                                                      color: ColorManager.black,
                                                      size: AppSize.s25,
                                                    )),
                                              ),
                                              Expanded(
                                                flex: 13,
                                                child: Container(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right:
                                                                AppPadding.p14),
                                                    child: AutoSizeText(
                                                        state.visaStatus
                                                            ? "صادرة"
                                                            : "غير صادرة",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        style: getRegularStyle(
                                                            color: ColorManager
                                                                .lightGrey,
                                                            fontSize: FontSize
                                                                .s12.sp))),
                                              ),
                                              Expanded(
                                                flex: 6,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  margin: const EdgeInsets.only(
                                                      top: AppMargin.m16,
                                                      bottom: AppMargin.m16),
                                                  width: 70,
                                                  decoration: BoxDecoration(
                                                      border: Border(
                                                          left: BorderSide(
                                                              color: ColorManager
                                                                  .lightGrey
                                                                  .withValues(
                                                                      alpha:
                                                                          0.5),
                                                              width:
                                                                  AppSize.s2))),
                                                  child: AutoSizeText(
                                                    "حالة التاشيرة",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: getSemiBoldStyle(
                                                        color:
                                                            ColorManager.black,
                                                        fontSize:
                                                            FontSize.s12.sp),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: AppSize.s30),
                                      //!first Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسمك",
                                        title: 'الإسم الاول',
                                        valueKey: 'firstName',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.text,
                                        focusNode: _firstNameNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال الاسم الاول ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _firstName = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context)
                                              .requestFocus(_lastNameFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! last Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسم العائلة",
                                        title: 'إسم العائلة',
                                        valueKey: 'lastName',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.text,
                                        focusNode: _lastNameFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال اسم العائلة ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _lastName = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context).requestFocus(
                                              _ssnNumberFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! SSN Number input field
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: 'ادخل  رقم الهوية',
                                        title: " رقم الهوية",
                                        valueKey: 'ssnNumber',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.number,
                                        focusNode: _ssnNumberFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال  رقم الهوية ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _ssnNumber = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context).requestFocus(
                                              _phoneNumberFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! Date input field
                                      DateTextFormField(
                                          isRegister: false,
                                          title: "تاريخ الميلاد",
                                          dateData: state.date,
                                          onChooseDate: () => context
                                              .read<RecruitmentBloc>()
                                              .add(SelectRecruitmentDateEvent(
                                                  context))),
                                      const SizedBox(height: AppSize.s30),
                                      //! Phone number input field
                                      PhoneTextFormField(
                                          isRegister: false,
                                          isTitled: true,
                                          hintText: 'ادخل رقم الهاتف',
                                          title: "+966",
                                          valueKey: 'phoneNumberr',
                                          textInputAction: TextInputAction.next,
                                          keyboardType: TextInputType.phone,
                                          focusNode: _phoneNumberFocusNode,
                                          validator: (value) {
                                            if (value != null &&
                                                value.isEmpty) {
                                              return 'برجاء إدخال رقم الهاتف';
                                            }
                                            return null;
                                          },
                                          onSaved: (value) {
                                            _phoneNumber = value ?? "";
                                          },
                                          onFieldSubmitted: () => WidgetsBinding
                                                  .instance
                                                  .addPostFrameCallback((_) {
                                                FocusScope.of(context)
                                                    .requestFocus(
                                                        _cityNameFocusNode);
                                              })),
                                      const SizedBox(height: AppSize.s25),
                                      //!City Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسم المدينة",
                                        title: 'المدينة',
                                        valueKey: 'cityName',
                                        textInputAction: TextInputAction.done,
                                        keyboardType: TextInputType.text,
                                        focusNode: _cityNameFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال إسم المدينة   ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _cityName = value ?? "";
                                        },
                                        onFieldSubmitted: () =>
                                            _removeFocus(context),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          //! button
                          Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppPadding.p10),
                            child: SubmitButtonWidget(
                                textWord: "التالي",
                                onTapFunc: () async {
                                  if (_formKey.currentState == null) return;
                                  final isValid =
                                      _formKey.currentState!.validate();
                                  _removeFocus(context);
                                  if (!isValid) {
                                    return null;
                                  }
                                  _formKey.currentState!.save();

                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              RecruitmentSummaryScreen(
                                                serviceType:
                                                    ServiceType.recruitment,
                                                houseKeeperName:
                                                    housekeeperName ??
                                                        AppConstants.empty,
                                                firstName: _firstName,
                                                lastName: _lastName,
                                                cityName: _cityName,
                                                phoneNumber: _phoneNumber,
                                                ssnNumber: _ssnNumber,
                                                date: state.date,
                                                visaStatus: state.visaStatus,
                                                housekeeperId: housekeeperId ??
                                                    AppConstants.empty,
                                              )));
                                }),
                          ),
                        ]);
                  })),
        );
      case ServiceType.hire:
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
                      previous.date != current.date,
                  builder: (context, state) {
                    return Column(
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
                            height: 5.h,
                            width: double.infinity,
                            child: AutoSizeText(
                              "بياناتك التعاقد  - تأجير",
                              overflow: TextOverflow.ellipsis,
                              maxLines: MaxLinesValues.max1,
                              textAlign: TextAlign.center,
                              style: getBoldStyle(
                                  color: ColorManager.black,
                                  fontSize: FontSize.s16.sp),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(
                                  top: AppMargin.m20,
                                  right: AppMargin.m22,
                                  left: AppMargin.m22),
                              child: SingleChildScrollView(
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      //! housekeeper Name
                                      Container(
                                        alignment: Alignment.center,
                                        height: 6.h,
                                        decoration: BoxDecoration(
                                            color: ColorManager.white,
                                            borderRadius: BorderRadius.circular(
                                                RadiusValues.r16)),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: 13,
                                              child: Container(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right:
                                                              AppPadding.p14),
                                                  child: AutoSizeText(
                                                    housekeeperName ?? "",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    style: getSemiBoldStyle(
                                                        color: ColorManager
                                                            .primary,
                                                        fontSize:
                                                            FontSize.s12.sp),
                                                  )),
                                            ),
                                            Expanded(
                                              flex: 6,
                                              child: Container(
                                                alignment: Alignment.center,
                                                margin: const EdgeInsets.only(
                                                    top: AppMargin.m16,
                                                    bottom: AppMargin.m16),
                                                width: 70,
                                                decoration: BoxDecoration(
                                                    border: Border(
                                                        left: BorderSide(
                                                            color: ColorManager
                                                                .lightGrey
                                                                .withValues(
                                                                    alpha: 0.5),
                                                            width:
                                                                AppSize.s2))),
                                                child: AutoSizeText(
                                                  "إسم العاملة ",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: getSemiBoldStyle(
                                                      color: ColorManager.black,
                                                      fontSize:
                                                          FontSize.s12.sp),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: AppSize.s30),
                                      //! duration  input field
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: '6 شهور',
                                        title: "فترة التعاقد",
                                        valueKey: 'ssnNumber',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.number,
                                        focusNode: _durationFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال فترة التعاقد';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _duration = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context)
                                              .requestFocus(_firstNameNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),

                                      //!first Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسمك",
                                        title: 'الإسم الاول',
                                        valueKey: 'firstName',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.text,
                                        focusNode: _firstNameNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال الاسم الاول ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _firstName = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context)
                                              .requestFocus(_lastNameFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! last Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسم العائلة",
                                        title: 'إسم العائلة',
                                        valueKey: 'lastName',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.text,
                                        focusNode: _lastNameFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال اسم العائلة ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _lastName = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context).requestFocus(
                                              _ssnNumberFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! SSN Number input field
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: 'ادخل  رقم الهوية',
                                        title: " رقم الهوية",
                                        valueKey: 'ssnNumber',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.number,
                                        focusNode: _ssnNumberFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال  رقم الهوية ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _ssnNumber = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context).requestFocus(
                                              _phoneNumberFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! Date input field
                                      DateTextFormField(
                                          isRegister: false,
                                          title: "تاريخ الميلاد",
                                          dateData: state.date,
                                          onChooseDate: () => context
                                              .read<HireBloc>()
                                              .add(SelectHireDateEvent(
                                                  context))),
                                      const SizedBox(height: AppSize.s30),
                                      //! Phone number input field
                                      PhoneTextFormField(
                                          isRegister: false,
                                          isTitled: true,
                                          hintText: 'ادخل رقم الهاتف',
                                          title: "+966",
                                          valueKey: 'phoneNumberr',
                                          textInputAction: TextInputAction.next,
                                          keyboardType: TextInputType.phone,
                                          focusNode: _phoneNumberFocusNode,
                                          validator: (value) {
                                            if (value != null &&
                                                value.isEmpty) {
                                              return 'برجاء إدخال رقم الهاتف';
                                            }
                                            return null;
                                          },
                                          onSaved: (value) {
                                            _phoneNumber = value ?? "";
                                          },
                                          onFieldSubmitted: () => WidgetsBinding
                                                  .instance
                                                  .addPostFrameCallback((_) {
                                                FocusScope.of(context)
                                                    .requestFocus(
                                                        _cityNameFocusNode);
                                              })),
                                      const SizedBox(height: AppSize.s25),
                                      //!City Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسم المدينة",
                                        title: 'المدينة',
                                        valueKey: 'cityName',
                                        textInputAction: TextInputAction.done,
                                        keyboardType: TextInputType.text,
                                        focusNode: _cityNameFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال إسم المدينة   ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _cityName = value ?? "";
                                        },
                                        onFieldSubmitted: () =>
                                            _removeFocus(context),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          //! button
                          Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppPadding.p10),
                            child: SubmitButtonWidget(
                                textWord: "التالي",
                                onTapFunc: () async {
                                  if (_formKey.currentState == null) return;
                                  final isValid =
                                      _formKey.currentState!.validate();
                                  _removeFocus(context);
                                  if (!isValid) {
                                    return null;
                                  }
                                  _formKey.currentState!.save();

                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              RecruitmentSummaryScreen(
                                                serviceType: ServiceType.hire,
                                                houseKeeperName:
                                                    housekeeperName ??
                                                        AppConstants.empty,
                                                firstName: _firstName,
                                                lastName: _lastName,
                                                cityName: _cityName,
                                                phoneNumber: _phoneNumber,
                                                ssnNumber: _ssnNumber,
                                                date: state.date,
                                                duration: int.parse(_duration),
                                                housekeeperId: housekeeperId ??
                                                    AppConstants.empty,
                                              )));
                                }),
                          ),
                        ]);
                  })),
        );
      case ServiceType.transfer:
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
              body: BlocBuilder<TransferBloc, TransferState>(
                  buildWhen: (previous, current) =>
                      previous.date != current.date,
                  builder: (context, state) {
                    return Column(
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
                            height: 5.h,
                            width: double.infinity,
                            child: AutoSizeText(
                              "بياناتك التعاقد  -  نقل خدمة",
                              overflow: TextOverflow.ellipsis,
                              maxLines: MaxLinesValues.max1,
                              textAlign: TextAlign.center,
                              style: getBoldStyle(
                                  color: ColorManager.black,
                                  fontSize: FontSize.s16.sp),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(
                                  top: AppMargin.m20,
                                  right: AppMargin.m22,
                                  left: AppMargin.m22),
                              child: SingleChildScrollView(
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      //! housekeeper Nname
                                      Container(
                                        alignment: Alignment.center,
                                        height: 6.h,
                                        decoration: BoxDecoration(
                                            color: ColorManager.white,
                                            borderRadius: BorderRadius.circular(
                                                RadiusValues.r16)),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: 13,
                                              child: Container(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right:
                                                              AppPadding.p14),
                                                  child: AutoSizeText(
                                                    housekeeperName ?? "",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    style: getSemiBoldStyle(
                                                        color: ColorManager
                                                            .primary,
                                                        fontSize:
                                                            FontSize.s12.sp),
                                                  )),
                                            ),
                                            Expanded(
                                              flex: 6,
                                              child: Container(
                                                alignment: Alignment.center,
                                                margin: const EdgeInsets.only(
                                                    top: AppMargin.m16,
                                                    bottom: AppMargin.m16),
                                                width: 70,
                                                decoration: BoxDecoration(
                                                    border: Border(
                                                        left: BorderSide(
                                                            color: ColorManager
                                                                .lightGrey
                                                                .withValues(
                                                                    alpha: 0.5),
                                                            width:
                                                                AppSize.s2))),
                                                child: AutoSizeText(
                                                  "إسم العاملة ",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: getSemiBoldStyle(
                                                      color: ColorManager.black,
                                                      fontSize:
                                                          FontSize.s12.sp),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: AppSize.s30),

                                      //!first Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسمك",
                                        title: 'الإسم الاول',
                                        valueKey: 'firstName',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.text,
                                        focusNode: _firstNameNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال الاسم الاول ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _firstName = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context)
                                              .requestFocus(_lastNameFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! last Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسم العائلة",
                                        title: 'إسم العائلة',
                                        valueKey: 'lastName',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.text,
                                        focusNode: _lastNameFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال اسم العائلة ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _lastName = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context).requestFocus(
                                              _ssnNumberFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! SSN Number input field
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: 'ادخل  رقم الهوية',
                                        title: " رقم الهوية",
                                        valueKey: 'ssnNumber',
                                        textInputAction: TextInputAction.next,
                                        keyboardType: TextInputType.number,
                                        focusNode: _ssnNumberFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال  رقم الهوية ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _ssnNumber = value ?? "";
                                        },
                                        onFieldSubmitted: () => WidgetsBinding
                                            .instance
                                            .addPostFrameCallback((_) {
                                          FocusScope.of(context).requestFocus(
                                              _phoneNumberFocusNode);
                                        }),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                      //! Date input field
                                      DateTextFormField(
                                          isRegister: false,
                                          title: "تاريخ الميلاد",
                                          dateData: state.date,
                                          onChooseDate: () => context
                                              .read<TransferBloc>()
                                              .add(SelectTransferDateEvent(
                                                  context))),
                                      const SizedBox(height: AppSize.s30),
                                      //! Phone number input field
                                      PhoneTextFormField(
                                          isRegister: false,
                                          isTitled: true,
                                          hintText: 'ادخل رقم الهاتف',
                                          title: "+966",
                                          valueKey: 'phoneNumberr',
                                          textInputAction: TextInputAction.next,
                                          keyboardType: TextInputType.phone,
                                          focusNode: _phoneNumberFocusNode,
                                          validator: (value) {
                                            if (value != null &&
                                                value.isEmpty) {
                                              return 'برجاء إدخال رقم الهاتف';
                                            }
                                            return null;
                                          },
                                          onSaved: (value) {
                                            _phoneNumber = value ?? "";
                                          },
                                          onFieldSubmitted: () => WidgetsBinding
                                                  .instance
                                                  .addPostFrameCallback((_) {
                                                FocusScope.of(context)
                                                    .requestFocus(
                                                        _cityNameFocusNode);
                                              })),
                                      const SizedBox(height: AppSize.s25),
                                      //!City Name
                                      CustomTextFormField(
                                        isRegister: false,
                                        hintText: "إدخل إسم المدينة",
                                        title: 'المدينة',
                                        valueKey: 'cityName',
                                        textInputAction: TextInputAction.done,
                                        keyboardType: TextInputType.text,
                                        focusNode: _cityNameFocusNode,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            return 'برجاء إدخال إسم المدينة   ';
                                          }
                                          return null;
                                        },
                                        onSaved: (value) {
                                          _cityName = value ?? "";
                                        },
                                        onFieldSubmitted: () =>
                                            _removeFocus(context),
                                      ),
                                      const SizedBox(height: AppSize.s25),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          //! button
                          Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppPadding.p10),
                            child: SubmitButtonWidget(
                                textWord: "التالي",
                                onTapFunc: () async {
                                  if (_formKey.currentState == null) return;
                                  final isValid =
                                      _formKey.currentState!.validate();
                                  _removeFocus(context);
                                  if (!isValid) {
                                    return null;
                                  }
                                  _formKey.currentState!.save();

                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              RecruitmentSummaryScreen(
                                                serviceType:
                                                    ServiceType.transfer,
                                                houseKeeperName:
                                                    housekeeperName ??
                                                        AppConstants.empty,
                                                firstName: _firstName,
                                                lastName: _lastName,
                                                cityName: _cityName,
                                                phoneNumber: _phoneNumber,
                                                ssnNumber: _ssnNumber,
                                                date: state.date,
                                                housekeeperId: housekeeperId ??
                                                    AppConstants.empty,
                                              )));
                                }),
                          ),
                        ]);
                  })),
        );
    }
  }
}
