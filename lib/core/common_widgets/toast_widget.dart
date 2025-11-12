import 'package:flutter/material.dart';
import '../resources/color_manager.dart';
import '../resources/styles_manager.dart';
import '../resources/values_manager.dart';

class CustomToast extends StatelessWidget {
  final String message;
  final Duration duration;

  const CustomToast({
    super.key,
    required this.message,
    this.duration = const Duration(seconds: 2),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: ColorManager.black,
        borderRadius: BorderRadius.circular(RadiusValues.r8),
      ),
      child: Text(
        message,
        style: getRegularStyle(color: ColorManager.white),
      ),
    );
  }
}
