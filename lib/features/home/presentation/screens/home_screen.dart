// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:house_keeper/core/resources/asset_manager.dart';
import 'package:house_keeper/core/resources/color_manager.dart';
import 'package:house_keeper/core/resources/styles_manager.dart';
import 'package:house_keeper/core/resources/values_manager.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../contract/presentation/screens/contracts_screen.dart';
import '../../../more/presentation/screens/more_screen.dart';
import '../../../orders/presentation/screens/orders_screen.dart';
import 'home_feature_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PersistentTabController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);
  }

  List<Widget> _buildScreens() {
    return [
      HomeFeatureScreen(),
      const ContractsScreen(),
      OrderScreen(),
      const MoreScreen(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        inactiveIcon: SvgPicture.asset(ImageAssets.navHome),
        icon: SvgPicture.asset(
          ImageAssets.activeNavHome,
        ),
        title: "الرئيسية",
        textStyle: getRegularStyle(color: ColorManager.black),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.lightGrey,
        activeColorSecondary: ColorManager.primary,
        inactiveColorSecondary: ColorManager.lightGrey,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(ImageAssets.activeNavContract),
        inactiveIcon: SvgPicture.asset(ImageAssets.navContract),
        title: "العقود",
        textStyle: getRegularStyle(color: ColorManager.black),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.lightGrey,
        activeColorSecondary: ColorManager.primary,
        inactiveColorSecondary: ColorManager.lightGrey,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(ImageAssets.activeNavOrders),
        inactiveIcon: SvgPicture.asset(ImageAssets.navOrders),
        title: "الطلبات",
        textStyle: getRegularStyle(color: ColorManager.black),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.lightGrey,
        activeColorSecondary: ColorManager.primary,
        inactiveColorSecondary: ColorManager.lightGrey,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(ImageAssets.activeNavMore),
        inactiveIcon: SvgPicture.asset(ImageAssets.navMore),
        title: "المزيد",
        textStyle: getRegularStyle(color: ColorManager.black),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.lightGrey,
        activeColorSecondary: ColorManager.primary,
        inactiveColorSecondary: ColorManager.lightGrey,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      margin: const EdgeInsets.only(
          left: AppMargin.m20, right: AppMargin.m20, bottom: AppMargin.m20),
      resizeToAvoidBottomInset: true,
      padding: const EdgeInsets.only(
        top: AppPadding.p5,
      ),
      backgroundColor: Colors.white,
      navBarStyle: NavBarStyle.style14, // Choose the nav bar style with dots
    );
  }
}
