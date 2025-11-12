// ignore_for_file: must_be_immutable
import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:house_keeper/core/common_widgets/submit_button_widget.dart';
import 'package:house_keeper/core/common_widgets/toast_widget.dart';
import 'package:house_keeper/core/resources/font_manager.dart';
import 'package:house_keeper/core/resources/styles_manager.dart';
import 'package:house_keeper/core/resources/values_manager.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/common_widgets/circular_progress_indicator_widget.dart';
import '../../../../core/resources/color_manager.dart';

import '../../../../core/utils/enums.dart';
import '../bloc/authentication_bloc.dart';
import '../widgets/password_text_form_field_widget.dart';
import '../widgets/phone_text_form_field_widget.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  void showToast(BuildContext context, String message,
      {Duration duration = const Duration(seconds: 2)}) {
    OverlayState? overlayState = Overlay.of(context);
    OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          bottom: 32.0,
          left: 0,
          right: 0,
          child: Center(
            child: CustomToast(
              message: message,
              duration: duration,
            ),
          ),
        );
      },
    );

    overlayState.insert(overlayEntry);

    Future.delayed(duration, () {
      overlayEntry.remove();
    });
  }

  final _passwordFocusNode = FocusNode();

  String _password = "";
  final _phoneFocusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey();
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AutoSizeText(
                'تسجيل دخول',
                style: getSemiBoldStyle(
                  fontSize: FontSize.s22.sp,
                  color: ColorManager.black,
                ),
              ),
              const SizedBox(height: AppSize.s16),
              AutoSizeText(
                'مرحباً بعودتك',
                style: getMediumStyle(
                  fontSize: FontSize.s14.sp,
                  color: ColorManager.black,
                ),
              ),
              const SizedBox(height: AppSize.s60),
              //! Phone number input field
              PhoneTextFormField(
                hintText: 'ادخل رقم الهاتف',
                title: "+966",
                valueKey: 'phoneNumberr',
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.phone,
                focusNode: _phoneFocusNode,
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
                  FocusScope.of(context).requestFocus(_passwordFocusNode);
                }),
              ),
              const SizedBox(height: AppSize.s25),
              //! Password input field
              PasswordTextFormField(
                hintText: 'ادخل كلمة المرور ',
                title: "كلمة المرور",
                valueKey: 'password',
                textInputAction: TextInputAction.done,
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
                  _removeFocus(context);
                },
                obsecureFunc: () {
                  context
                      .read<AuthenticationBloc>()
                      .add(const ChangeObsecure());
                },
              ),
              const SizedBox(height: AppSize.s30),
              Align(
                alignment: Alignment.center,
                child: GestureDetector(
                  onTap: () {
                    //TODO:GO TO Forgot Password Screenn
                  },
                  child: RichText(
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      style: getRegularStyle(
                          color: ColorManager.black, fontSize: FontSize.s12.sp),
                      children: [
                        TextSpan(
                          text: 'هل نسيت ',
                          style: getRegularStyle(
                              color: ColorManager.black,
                              fontSize: FontSize.s12.sp),
                        ),
                        TextSpan(
                          text: 'كلمة المرور',
                          style: getRegularStyle(
                              color: ColorManager.primary,
                              fontSize: FontSize.s12.sp,
                              decoration: TextDecoration.underline),
                        ),
                        TextSpan(
                          text: '؟',
                          style: getRegularStyle(
                              color: ColorManager.black,
                              fontSize: FontSize.s12.sp),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSize.s60),
              //! submit Button

              state.loginState == LogintState.loading
                  ? const Center(
                      child: CustomLoadinIndicator(),
                    )
                  : SubmitButtonWidget(
                      textWord: "تسجيل الدخول",
                      onTapFunc: () async {
                        if (_formKey.currentState == null) return;
                        final isValid = _formKey.currentState!.validate();
                        _removeFocus(context);
                        if (!isValid) {
                          return null;
                        }
                        _formKey.currentState!.save();

                        context
                            .read<AuthenticationBloc>()
                            .add(LoginEvent(_phoneNumber, _password, context));
                      }),
            ],
          ),
        );
      }),
    );
  }
}
