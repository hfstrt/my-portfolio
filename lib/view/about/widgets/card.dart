import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/style/const_style.dart';

class ViewCard extends StatelessWidget {
  final String numbe;
  final String fTitle;
  final String sTitle;
  const ViewCard(
      {super.key,
      required this.numbe,
      required this.fTitle,
      required this.sTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: MyColors.deepBlue,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white,
          width: 0.3,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            numbe,
            style: AppTextStyle.numberTextStyle(context),
          ),
          const SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                fTitle,
                style: AppTextStyle.headerTextStyle(context),
              ),
              Text(
                sTitle,
                style: AppTextStyle.headerTextStyle(context),
              ),
            ],
          )
        ],
      ),
    );
  }
}
