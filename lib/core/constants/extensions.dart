import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension ImagePathExt on String {
  // Images
  String get pngImg => "assets/images/$this.png";
  String get jpgImg => "assets/images/$this.jpg";
  String get jpegImg => "assets/images/$this.jpeg";
  String get svgImg => "assets/images/$this.svg";
  String get svgaImg => "assets/images/$this.svga";
  String get jsonImg => "assets/images/$this.json";
  String get gifImg => "assets/images/$this.gif";
  // Icons
  String get pngIcon => "assets/icons/$this.png";
  String get svgaVip => "assets/vip/$this.svga";
  String get pngVip => "assets/vip/$this.png";
  String get svgaBottomNav => "assets/bottom_nav/$this.svga";
  String get svgaGridList => "assets/images/$this.svga";
  String get jpgIcon => "assets/icons/$this.jpg";
  String get jpegIcon => "assets/icons/$this.jpeg";
  String get svgIcon => "assets/icons/$this.svg";
  String get svgaIcon => "assets/icons/$this.svga";
}


extension PaddingExt on BuildContext {
  EdgeInsetsDirectional paddingOnly({
    double end = 0,
    double top = 0,
    double start = 0,
    double bottom = 0,
  }) {
    return EdgeInsetsDirectional.only(
      end: end.w,
      top: top.h,
      start: start.w,
      bottom: bottom.h,
    );
  }

  EdgeInsetsDirectional paddingSymmetric({
    double horizontal = 0,
    double vertical = 0,
  }) {
    return EdgeInsetsDirectional.symmetric(
      horizontal: horizontal.w,
      vertical: vertical.h,
    );
  }

  EdgeInsetsDirectional paddingAll(double value) {
    return EdgeInsetsDirectional.all(value.h);
  }

  EdgeInsets paddingZero() => EdgeInsets.zero;
}

extension TextThemeExt on BuildContext {
  TextStyle get titleLarge => Theme.of(this).textTheme.titleLarge!;
  TextStyle get bodyLarge => Theme.of(this).textTheme.bodyLarge!;
  TextStyle get bodyMedium => Theme.of(this).textTheme.bodyMedium!;
  TextStyle get bodySmall => Theme.of(this).textTheme.bodySmall!;
}

extension FontExt on TextStyle {
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);
  TextStyle get underline => copyWith(decoration: TextDecoration.underline);
  TextStyle get w100 => copyWith(fontWeight: FontWeight.w100);
  TextStyle get w200 => copyWith(fontWeight: FontWeight.w200);
  TextStyle get w300 => copyWith(fontWeight: FontWeight.w300);
  TextStyle get w400 => copyWith(fontWeight: FontWeight.w400);
  TextStyle get w500 => copyWith(fontWeight: FontWeight.w500);
  TextStyle get w600 => copyWith(fontWeight: FontWeight.w600);
  TextStyle get w700 => copyWith(fontWeight: FontWeight.w700);
  TextStyle get w800 => copyWith(fontWeight: FontWeight.w800);
  TextStyle get w900 => copyWith(fontWeight: FontWeight.w900);
  TextStyle size(double size) => copyWith(fontSize: size.sp);
  TextStyle colorExt(Color color) => copyWith(color: color);
}



