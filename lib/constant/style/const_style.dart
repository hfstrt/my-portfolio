import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/constant/colors/const_color.dart';

class AppTextStyle {
  static TextStyle headerTextStyle(context) {
    return GoogleFonts.lato(
        fontSize: 20, fontWeight: FontWeight.w600, color: MyColors.wight);
  }

  static TextStyle actionButtonTextStyle(context) {
    return GoogleFonts.acme(
        fontSize: 16, fontWeight: FontWeight.w500, color: MyColors.wight);
  }

  static TextStyle normalBoldTextStyle(context) {
    // ignore: non_constant_identifier_names
    double Wsize = MediaQuery.of(context).size.width;
    return GoogleFonts.mukta(
        fontSize: Wsize > 580 ? 30 : 18,
        fontWeight: FontWeight.w500,
        color: MyColors.wight);
  }

  static TextStyle nameTextStyle(context) {
    return GoogleFonts.rubikMoonrocks(
        fontSize: 48, fontWeight: FontWeight.w500, color: MyColors.wight);
  }

  static TextStyle paraTextStyle(context) {
    return GoogleFonts.cabin(fontSize: 16, color: Colors.grey);
  }

  static TextStyle numberTextStyle(context) {
    return GoogleFonts.alata(
        fontSize: 48, fontWeight: FontWeight.w500, color: Colors.blue);
  }
}
