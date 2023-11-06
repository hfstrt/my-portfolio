import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/values.dart';

class BottomLayout extends StatelessWidget {
  const BottomLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(children: [
      Divider(color: MyColors.wight),
      SizedBox(height: 50),
      Center(
        child: Text(
          ValueClass.copyrite,
          style: TextStyle(color: Colors.grey),
        ),
      )
    ]);
  }
}
