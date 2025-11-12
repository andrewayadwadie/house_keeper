import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';
import '../bloc/authentication_bloc.dart';

class PasswordTextFormField extends StatelessWidget {
  final String hintText;
  final String title;

  final String valueKey;
  final TextInputAction textInputAction;
  final Function()? onFieldSubmitted;
  final Function()? onTap;
  final String? Function(String?)? validator;
  final Function(String?)? onSaved;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final bool obscureText;
  final Function()? obsecureFunc;
  final bool isRegister;
  final Function(String)? onChanged;
  const PasswordTextFormField({
    super.key,
    required this.hintText,
    required this.title,
    required this.valueKey,
    required this.textInputAction,
    this.onFieldSubmitted,
    this.onTap,
    this.validator,
    this.onSaved,
    this.isRegister = false,
    required this.keyboardType,
    required this.obsecureFunc,
    this.focusNode,
    required this.obscureText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
        builder: (context, state) {
      return Container(
        alignment: Alignment.center,
        height: 6.h,
        decoration: BoxDecoration(
            color: isRegister ? ColorManager.white : Colors.white,
            borderRadius: BorderRadius.circular(RadiusValues.r16)),
        child: Row(
          children: [
            Expanded(
                flex: 3,
                child: GestureDetector(
                  onTap: obsecureFunc,
                  child: SizedBox(
                    child: Icon(
                      state.visiabilty
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: ColorManager.black,
                      size: AppSize.s20,
                    ),
                  ),
                )),
            Expanded(
              flex: 13,
              child: Container(
                padding: const EdgeInsets.only(right: AppPadding.p14),
                // color: Colors.red,
                child: TextFormField(
                  key: ValueKey(valueKey),
                  textInputAction: textInputAction,
                  onEditingComplete: onFieldSubmitted,
                  validator: validator,
                  onSaved: onSaved,
                  onTap: onTap,
                  onChanged: onChanged,
                  obscureText: obscureText,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: getRegularStyle(
                        color: ColorManager.lightGrey,
                        fontSize: FontSize.s12.sp),
                    hintTextDirection: TextDirection.rtl,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16.0),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                  ),
                  keyboardType: keyboardType,
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(
                    top: AppMargin.m16, bottom: AppMargin.m16),
                width: 70,
                decoration: BoxDecoration(
                    border: Border(
                        left: BorderSide(
                            color:
                                ColorManager.lightGrey.withValues(alpha: 0.5),
                            width: AppSize.s2))),
                child: AutoSizeText(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: getSemiBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s12.sp),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
