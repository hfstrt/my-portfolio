import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';

class SkillProgress extends StatelessWidget {
  final double percentage;
  final String skillName;
  const SkillProgress(
      {Key? key, required this.percentage, required this.skillName})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              skillName,
              style: AppTextStyle.headerTextStyle(context),
            ),
            Text("$percentage%", style: AppTextStyle.headerTextStyle(context)),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: Colors.grey,
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
