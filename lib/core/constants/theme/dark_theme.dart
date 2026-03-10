import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../color_manager.dart';

ThemeData darkTheme() {
  final ThemeData base = ThemeData.dark();
  return base.copyWith(
    scaffoldBackgroundColor: ColorManager.greyColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: ColorManager.greyColor,
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: ColorManager.greyColor,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      iconTheme: IconThemeData(
        color: ColorManager.greyColor,
      ),
    ),
    tabBarTheme: const TabBarThemeData(
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(
          color: ColorManager.greyColor,
          width: 2,
        ),
      ),
      unselectedLabelColor: ColorManager.greyColor,
      labelColor: ColorManager.greyColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.greyColor,
        foregroundColor: ColorManager.greyColor,
        splashFactory: NoSplash.splashFactory,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: ColorManager.greyColor,
      modalBackgroundColor: ColorManager.greyColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: ColorManager.blackColor,
      foregroundColor: Colors.white,
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: ColorManager.greyColor,
      tileColor: ColorManager.greyColor,
    ),
    switchTheme: const SwitchThemeData(
      thumbColor: MaterialStatePropertyAll(ColorManager.greyColor),
      trackColor: MaterialStatePropertyAll(Color(0xFF344047)),
    ),
  );
}
