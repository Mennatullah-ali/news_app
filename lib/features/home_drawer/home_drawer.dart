import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/resources/colors_manager.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, required this.goToCategories});
  final void Function() goToCategories;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorsManager.black17,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: 166.h,
            color: ColorsManager.white,
            child: Text(
              "News App",
              style: GoogleFonts.inter(
                color: ColorsManager.black17,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
          SizedBox(height: 16.h,),
          InkWell(
            onTap: (){
              goToCategories();
              Navigator.pop(context);
            },
            child: Row(
              children: [
                Icon(Icons.home_outlined, color: ColorsManager.white,size: 24,),
                SizedBox(width: 8.w,),
                Text("Go To Home", style: GoogleFonts.inter(color: ColorsManager.white, fontWeight: FontWeight.bold, fontSize: 20.sp),),
              ],
            ),
          )
        ],
      ),
    );
  }
}
