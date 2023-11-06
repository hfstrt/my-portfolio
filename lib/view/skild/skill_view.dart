import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';

import 'widgets/skill_progress.dart';

class SkilPage extends StatelessWidget {
  const SkilPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
            child: Text(
          "Skills",
          style: AppTextStyle.headerTextStyle(context),
        )),
        Text(
          ValueClass.aboutMySkills,
          style: AppTextStyle.normalBoldTextStyle(context),
        ),
        const SizedBox(
          height: 40,
        ),
        Row(
          children: [
            const Expanded(
              child: Column(children: [
                SkillProgress(percentage: 75, skillName: "Html"),
                SkillProgress(percentage: 70, skillName: "CSS"),
                SkillProgress(percentage: 65, skillName: "Kotlin"),
                SkillProgress(percentage: 65, skillName: "Firebase"),
              ]),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.1),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkillProgress(percentage: 75, skillName: "Android"),
                  SkillProgress(percentage: 75, skillName: "Flutter"),
                  SkillProgress(percentage: 65, skillName: "Dart"),
                  SkillProgress(percentage: 70, skillName: "SQLite"),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
