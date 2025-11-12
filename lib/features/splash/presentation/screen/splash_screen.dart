// ignore_for_file: library_private_types_in_public_api

import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:house_keeper/core/common_widgets/circular_progress_indicator_widget.dart';
import 'package:house_keeper/core/resources/values_manager.dart';
import 'package:house_keeper/features/splash/presentation/bloc/splash_bloc.dart';

import '../../../../core/network/error_handler.dart';
import '../../../../core/resources/asset_manager.dart';
import '../../../../core/resources/color_manager.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/routes_manager.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/utils/enums.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  _unAuthorized() {
    _timer = Timer(
        const Duration(seconds: AppConstants.splashDelay), _goNextUnAuthorized);
  }

  _authorized() {
    _timer = Timer(
        const Duration(seconds: AppConstants.splashDelay), _goNextAuthorized);
  }

  _goNextUnAuthorized() {
    Navigator.pushReplacementNamed(context, Routes.guestScreen);
  }

  _goNextAuthorized() {
    Navigator.pushReplacementNamed(context, Routes.homeScreenRoute);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashBloc, SplashState>(builder: (context, state) {
      if (state.idsState == RequestState.error &&
          (state.idsMessage == ResponseMessage.FORBIDDEN ||
              state.idsMessage == ResponseMessage.UNAUTORISED)) {
        _unAuthorized();
      } else if (state.idsState == RequestState.loaded) {
        _authorized();
      }
 

      return SafeArea(
        child: GestureDetector(
          onTap: () async {
            String token = await CachHelper.getToken();
            log("token is : $token");
          },
          child: Scaffold(
              backgroundColor: ColorManager.white,
              body: Stack(
                children: [
                  state.idsState == RequestState.loading
                      ? const Center(child: CustomLoadinIndicator())
                      : Align(
                          alignment: Alignment.center,
                          child: Image.asset(
                            ImageAssets.splashLogo,
                          ),
                        ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppPadding.p30),
                      child: Image.asset(
                        ImageAssets.powerdBy,
                      ),
                    ),
                  ),
                ],
              )),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
