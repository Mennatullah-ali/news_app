import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/resources/colors_manager.dart';

class ThemeManager{
  static final ThemeData light=ThemeData();
  static final ThemeData dark=ThemeData(
    scaffoldBackgroundColor: ColorsManager.black17,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.black17,
      foregroundColor: ColorsManager.white,
      titleTextStyle: GoogleFonts.inter(fontSize: 20.sp, color: ColorsManager.white, fontWeight: FontWeight.w500),
      centerTitle: true,
    ),

    tabBarTheme: TabBarThemeData(
      indicatorColor: ColorsManager.white,
      labelStyle: GoogleFonts.inter(color: ColorsManager.white, fontWeight: FontWeight.bold, fontSize: 16.sp),
      unselectedLabelStyle: GoogleFonts.inter(color: ColorsManager.white, fontWeight: FontWeight.w500, fontSize: 14.sp),
    ),

    textTheme: TextTheme(
      titleMedium: GoogleFonts.inter(color: ColorsManager.white, fontSize: 24,fontWeight: FontWeight.w500),//hello in category view
      titleSmall: GoogleFonts.inter(color: ColorsManager.white, fontSize: 16,fontWeight: FontWeight.bold), //article title
      bodySmall: GoogleFonts.inter(color: ColorsManager.greyA0, fontSize: 12, fontWeight: FontWeight.w500), //article date and author

    )

  );
}