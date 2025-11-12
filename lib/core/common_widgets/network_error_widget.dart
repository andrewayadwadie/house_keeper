import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import '../resources/color_manager.dart';
import '../resources/font_manager.dart';
import '../resources/values_manager.dart';

class NetworkErrorWidget extends StatelessWidget {
  const NetworkErrorWidget(
      {super.key, required this.message, required this.reloadMethod});
  final String message;
  final VoidCallback reloadMethod;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorManager.transparent,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AutoSizeText(
              message,
              style: const TextStyle(fontSize: FontSize.s18),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: AppSize.s2.toInt(),
            ),
            const SizedBox(
              height: AppSize.s20,
            ),
            GestureDetector(
              onTap: reloadMethod,
              child: Container(
                alignment: Alignment.center,
                width: AppSize.s100,
                height: AppSize.s50,
                decoration: BoxDecoration(
                    color: ColorManager.primary,
                    borderRadius: BorderRadius.circular(RadiusValues.r10)),
                child: AutoSizeText(
                  "Reload",
                  style: TextStyle(
                      fontSize: FontSize.s18, color: ColorManager.white),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: AppSize.s2.toInt(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
