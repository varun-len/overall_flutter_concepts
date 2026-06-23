import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const clrWhiteFFFFFF = Color(0xffFFFFFF);
  static const clrBlack000000 = Color(0xff000000);
  static const Color clrSkyBlueC5E2E7 = Color(0xffC5E2E7);
  static const Color clrLightWhiteFFFFFF00 = Color(0xffFFFFFF00);
  static const Color clrBlueGrey3A4161 = Color(0xff3A4161);
  static const Color clrGreen67BC85 = Color(0xff67BC85);
  static const Color clrLighestWhiteEBECEF = Color(0xffEBECEF);
  static const Color clrLightCyanDFEFF2 = Color(0xffDFEFF2);
  static const Color clrLightGrey707070 = Color(0xff707070);
  static const Color clrLightestGreyCFCFCF = Color(0xffCFCFCF);
  static const Color clrSwitchGreyEDEDED = Color(0xffEDEDED);
  static const Color clrGreyishF5F5F5 = Color(0xffF5F5F5);
  static const Color clrRedFE3838 = Color(0xffFE3838);

  static const LinearGradient clrGradientBackground = LinearGradient(
    begin: Alignment.center,
    end: Alignment.bottomCenter,
    colors: [clrSkyBlueC5E2E7, clrWhiteFFFFFF],
  );

}