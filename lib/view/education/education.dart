import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';
import 'package:portfolio/view/education/widget/forPc.dart';
import 'package:portfolio/view/education/widget/forTab.dart';

class EducationPage extends StatelessWidget {
  const EducationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            "Resume",
            style: AppTextStyle.headerTextStyle(context),
          ),
        ),
        Text(
          ValueClass.aboutMySomeSkillOrEducation,
          style: AppTextStyle.normalBoldTextStyle(context),
        ),
        const SizedBox(
          height: 40,
        ),
        MediaQuery.of(context).size.width < 720
            ? const ResumeOnTab()
            : const ResumeOnPc()
      ],
    );
  }
}
