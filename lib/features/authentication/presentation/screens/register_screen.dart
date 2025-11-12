// ignore_for_file: must_be_immutable, unused_field

import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:house_keeper/core/common_widgets/submit_button_widget.dart';

import 'package:house_keeper/core/resources/font_manager.dart';
import 'package:house_keeper/core/resources/styles_manager.dart';
import 'package:house_keeper/core/resources/values_manager.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';
import '../../../../core/resources/color_manager.dart';

import '../../../../core/utils/enums.dart';
import '../bloc/authentication_bloc.dart';
import '../widgets/custom_text_form_field_widget.dart';
import '../widgets/date_text_form_field_widget.dart';
import '../widgets/password_text_form_field_widget.dart';
import '../widgets/phone_text_form_field_widget.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey();
  final _fullNameNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _cOpasswordFocusNode = FocusNode();
  final _ssnNumberFocusNode = FocusNode();
  final _phoneNumerFocusNode = FocusNode();

  String _fullName = "";
  String _password = "";
  String _cOpassword = "";
  String _ssnNumber = "";
  String _phoneNumber = "";

  void _removeFocus(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.offWhite,
      body: BlocBuilder<AuthenticationBloc, AuthenticationState>(
          builder: (context, state) {
        return Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 7.h,
                ),
                //! title
                AutoSizeText(
                  'إنشاء حساب',
                  style: getSemiBoldStyle(
                    fontSize: FontSize.s22.sp,
                    color: ColorManager.black,
                  ),
                  maxLines: MaxLinesValues.max2,
                ),
                const SizedBox(height: AppSize.s16),
                //! decription
                AutoSizeText(
                  'انشئ حسابك على تطبيق افق في اقل من خمسة دقيقه',
                  style: getMediumStyle(
                    fontSize: FontSize.s14.sp,
                    color: ColorManager.black,
                  ),
                  maxLines: MaxLinesValues.max2,
                ),
                const SizedBox(height: AppSize.s40),
                //! Full Name input field
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p25),
                  child: CustomTextFormField(
                    hintText: 'ادخل الإسم بالكامل',
                    title: "إدخل الاسم",
                    valueKey: 'fullName',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    focusNode: _fullNameNode,
                    validator: (value) {
                      if (value != null && value.isEmpty) {
                        return 'برجاء إدخال الاسم بالكامل ';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _fullName = value ?? "";
                    },
                    onFieldSubmitted: () =>
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                      FocusScope.of(context).requestFocus(_phoneNumerFocusNode);
                    }),
                  ),
                ),
                const SizedBox(height: AppSize.s30),
                //! Phone number input field
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p25),
                  child: PhoneTextFormField(
                    hintText: 'ادخل رقم الهاتف',
                    title: "+966",
                    valueKey: 'phoneNumberr',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.phone,
                    focusNode: _phoneNumerFocusNode,
                    validator: (value) {
                      if (value != null && value.isEmpty) {
                        return 'برجاء إدخال رقم الهاتف';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _phoneNumber = value ?? "";
                    },
                    onFieldSubmitted: () =>
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                      FocusScope.of(context).requestFocus(_ssnNumberFocusNode);
                    }),
                  ),
                ),
                const SizedBox(height: AppSize.s30),
                //! SSN Number input field
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p25),
                  child: CustomTextFormField(
                    hintText: 'ادخل  رقم البطاقة',
                    title: " رقم البطاقة",
                    valueKey: 'ssnNumber',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    focusNode: _ssnNumberFocusNode,
                    validator: (value) {
                      if (value != null && value.isEmpty) {
                        return 'برجاء إدخال  رقم البطاقة ';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _ssnNumber = value ?? "";
                    },
                    onFieldSubmitted: () =>
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                      FocusScope.of(context).requestFocus(_passwordFocusNode);
                    }),
                  ),
                ),
                const SizedBox(height: AppSize.s30),
                //! Date input field
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p25),
                  child: DateTextFormField(
                      title: "تاريخ الميلاد",
                      dateData: state.date,
                      onChooseDate: () => context
                          .read<AuthenticationBloc>()
                          .add(SelectDateEvent(context))),
                ),
                const SizedBox(height: AppSize.s30),

                //! Password input field
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p25),
                  child: PasswordTextFormField(
                    hintText: 'ادخل كلمة المرور ',
                    title: "كلمة المرور",
                    valueKey: 'password',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.visiblePassword,
                    focusNode: _passwordFocusNode,
                    validator: (value) {
                      if (value != null && value.isEmpty) {
                        return 'برجاء إدخال الباسورد';
                      }
                      return null;
                    },
                    obscureText: state.visiabilty,
                    onChanged: (value) {
                      _password = value;
                    },
                    onFieldSubmitted: () {
                      _formKey.currentState?.validate();
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        FocusScope.of(context)
                            .requestFocus(_cOpasswordFocusNode);
                      });
                    },
                    obsecureFunc: () {
                      context
                          .read<AuthenticationBloc>()
                          .add(const ChangeObsecure());
                    },
                  ),
                ),
                const SizedBox(height: AppSize.s30),
                //! confirm Password input field
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p25),
                  child: PasswordTextFormField(
                    hintText: 'ادخل كلمة المرور مرة أخري',
                    title: "تأكيد كلمة المرور",
                    valueKey: 'coPassword',
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.visiblePassword,
                    focusNode: _cOpasswordFocusNode,
                    validator: (value) {
                      if (value != null && value.isEmpty) {
                        return 'برجاء تأكيد الباسورد';
                      }
                      if (value != _password) {
                        return ' يجب أن تكون كلمة المرور مطابقة';
                      }
                      return null;
                    },
                    obscureText: state.cOvisiabilty,
                    onChanged: (value) {
                      _cOpassword = value;
                    },
                    onFieldSubmitted: () {
                      _formKey.currentState?.validate();

                      _removeFocus(context);
                    },
                    obsecureFunc: () {
                      context
                          .read<AuthenticationBloc>()
                          .add(const ChangeConfirmObsecure());
                    },
                  ),
                ),
                const SizedBox(height: AppSize.s30),
                //! submit Button
                state.registerState == RegisterState.loading
                    ? const Center(
                        child: CustomLoadinIndicator(),
                      )
                    : SubmitButtonWidget(
                        textWord: "انشاء حساب",
                        onTapFunc: () async {
                          if (_formKey.currentState == null) return;
                          final isValid = _formKey.currentState!.validate();
                          _removeFocus(context);
                          if (!isValid) {
                            return null;
                          }
                          _formKey.currentState!.save();
                          log("name : $_fullName");
                          log("phone : $_phoneNumber");

                          log("ssn : $_ssnNumber");
                          log("date : ${state.date}");
                          log("pass : $_password");
                          log("confirm : $_cOpassword");
                          context.read<AuthenticationBloc>().add(RegisterEvent(
                              _phoneNumber,
                              _password,
                              context,
                              _cOpassword,
                              _fullName,
                              state.date,
                              _ssnNumber));
                        }),
                const SizedBox(height: AppSize.s30),
                //! Policy
                Align(
                  alignment: Alignment.center,
                  child: GestureDetector(
                    onTap: () {},
                    child: RichText(
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(
                        style: getRegularStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s12.sp),
                        children: [
                          TextSpan(
                            text: 'بإنشاء حسابك انت توافق على',
                            style: getRegularStyle(
                                color: ColorManager.black,
                                fontSize: FontSize.s12.sp),
                          ),
                          TextSpan(
                            text: ' سياسة الخصوصية.',
                            style: getRegularStyle(
                                color: ColorManager.primary,
                                fontSize: FontSize.s12.sp,
                                decoration: TextDecoration.underline),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
