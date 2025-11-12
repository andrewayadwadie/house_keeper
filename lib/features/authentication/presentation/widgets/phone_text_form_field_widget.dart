import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/font_manager.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../../core/resources/values_manager.dart';

class PhoneTextFormField extends StatelessWidget {
  final String hintText;
  final String title;

  final String valueKey;
  final TextInputAction textInputAction;
  final Function()? onFieldSubmitted;

  final String? Function(String?)? validator;
  final Function(String?)? onSaved;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final bool isRegister;
  final bool isTitled;
  const PhoneTextFormField({
    super.key,
    required this.hintText,
    required this.title,
    required this.valueKey,
    required this.textInputAction,
    this.onFieldSubmitted,
    this.validator,
    this.onSaved,
    required this.keyboardType,
    this.focusNode,
    this.isRegister = false,
    this.isTitled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 6.h,
      decoration: BoxDecoration(
          color: isRegister ? ColorManager.white : Colors.white,
          borderRadius: BorderRadius.circular(RadiusValues.r16)),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.only(
                  top: AppMargin.m16, bottom: AppMargin.m16),
              decoration: BoxDecoration(
                  border: Border(
                      right: BorderSide(
                          color: ColorManager.lightGrey.withValues(alpha: 0.5),
                          width: AppSize.s2))),
              child: AutoSizeText(
                title,
                overflow: TextOverflow.ellipsis,
                style: getSemiBoldStyle(
                    color: ColorManager.black, fontSize: FontSize.s12.sp),
              ),
            ),
          ),
          Expanded(
            flex: 11,
            child: Container(
              padding: const EdgeInsets.only(right: AppPadding.p14),
              child: TextFormField(
                textAlign: TextAlign.center,
                key: ValueKey(valueKey),
                textInputAction: textInputAction,
                onEditingComplete: onFieldSubmitted,
                validator: validator,
                onSaved: onSaved,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: getRegularStyle(
                      color: ColorManager.lightGrey, fontSize: FontSize.s12.sp),
                  hintTextDirection: TextDirection.rtl,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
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
          if (isTitled)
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
                  "رقم التواصل",
                  overflow: TextOverflow.ellipsis,
                  style: getSemiBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s12.sp),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
