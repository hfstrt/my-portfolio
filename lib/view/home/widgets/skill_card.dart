import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../constant/colors/const_color.dart';
import '../../../constant/style/const_style.dart';

class SkillCard extends StatelessWidget {
  final String skillIcon;
  final String title;
  final String discription;

  const SkillCard({
    super.key,
    required this.skillIcon,
    required this.title,
    required this.discription,
  });

  @override
  Widget build(BuildContext context) {
    double boxSize = MediaQuery.of(context).size.width < 1080
        ? MediaQuery.of(context).size.width * 0.8
        : MediaQuery.of(context).size.width * 0.3;
    return Container(
      width: boxSize,
      margin: const EdgeInsets.only(
        bottom: 20,
      ),
      decoration: BoxDecoration(
        color: MyColors.deepBlue,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white,
          width: 0.3,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                discription,
                style: AppTextStyle.paraTextStyle(context),
              ),
            ),
          )
        ]),
      ),
    );
  }
}
