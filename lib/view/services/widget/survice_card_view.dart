import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../constant/colors/const_color.dart';
import '../../../constant/style/const_style.dart';

class SurviceCardView extends StatelessWidget {
  final String skillIcon;
  final String title;
  final String discription;
  const SurviceCardView(
      {super.key,
      required this.skillIcon,
      required this.title,
      required this.discription});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MyColors.deepBlue,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white,
          width: 0.3,
        ),
      ),
      padding: const EdgeInsets.all(5),
      child: Center(
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          SizedBox(
            height: 55,
            width: 55,
            child: SvgPicture.asset(
              skillIcon,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            title,
            style: AppTextStyle.headerTextStyle(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                discription,
                style: AppTextStyle.paraTextStyle(context),
                textAlign: TextAlign.center,
              ),
            ),
          )
        ]),
      ),
    );
  }
}
