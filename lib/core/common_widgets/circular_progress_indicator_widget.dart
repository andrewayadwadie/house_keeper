// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:house_keeper/core/resources/color_manager.dart';

class CustomLoadinIndicator extends StatelessWidget {
  const CustomLoadinIndicator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      color: ColorManager.primary,
      backgroundColor: Colors.white,
    );
  }
}
