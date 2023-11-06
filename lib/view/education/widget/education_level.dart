import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';

import '../../../constant/style/const_style.dart';

class EducationLeveCard extends StatelessWidget {
  final IconData icons;
  final String fTitle;
  final String subTitle;
  final String dicription;
  const EducationLeveCard(
      {super.key,
      required this.icons,
      required this.fTitle,
      required this.subTitle,
      required this.dicription});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icons,
          size: 52,
          color: MyColors.seeBlue,
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fTitle,
                style: AppTextStyle.headerTextStyle(context),
              ),
              Text(
                subTitle,
                style: AppTextStyle.actionButtonTextStyle(context),
              ),
              Text(
                dicription,
                style: AppTextStyle.paraTextStyle(context),
              ),
            ],
          ),
        )
      ],
    );
  }
}
