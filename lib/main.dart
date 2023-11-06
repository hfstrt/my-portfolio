import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/responsive/dasboard/destop.dart';
import 'package:portfolio/responsive/responsive.dart';
import 'package:portfolio/responsive/tablat/tablat.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "my portfolio",
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: MyColors.deepBlue,
        ),
        scaffoldBackgroundColor: MyColors.lightBlue,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
            .copyWith(secondary: Colors.white),
      ),
      home: Respnsive(
        mobile: TablatView(),
        pc: DestopView(),
        tab: TablatView(),
      ),
    );
  }
}
