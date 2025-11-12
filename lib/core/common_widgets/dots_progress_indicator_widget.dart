import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../resources/color_manager.dart';

class DotsLoadinIndicator extends StatelessWidget {
  const DotsLoadinIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingIndicator(
        indicatorType: Indicator.ballPulse,

        /// Required, The loading type of the widget
        colors: [
          ColorManager.primary,
          ColorManager.primary,
          ColorManager.primary
        ],

        /// Optional, The color collections
        strokeWidth: 2,

        /// Optional, The stroke of the line, only applicable to widget which contains line
        backgroundColor: ColorManager.transparent,

        /// Optional, Background of the widget
        pathBackgroundColor: ColorManager.black

        /// Optional, the stroke backgroundColor
        );
  }
}
