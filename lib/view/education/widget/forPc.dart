import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';
import 'package:portfolio/view/education/widget/education_divider.dart';
import 'package:portfolio/view/education/widget/education_level.dart';

class ResumeOnPc extends StatelessWidget {
  const ResumeOnPc({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Education",
                style: AppTextStyle.headerTextStyle(context),
              ),
              const SizedBox(height: 30),
              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: ValueClass.education.length,
                  itemBuilder: (context, index) {
                    var currentItem = ValueClass.education[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EducationLeveCard(
                          icons: Icons.sticky_note_2_rounded,
                          fTitle: currentItem.educationName,
                          subTitle: currentItem.instutedName,
                          dicription: currentItem.educationDiscrption,
                        ),
                        index != ValueClass.education.length - 1
                            ? const EducationDiviser()
                            : const SizedBox(height: 10),
                      ],
                    );
                  },
                ),
              )
            ],
          ),
        ),
        const SizedBox(width: 30),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Experience",
                style: AppTextStyle.headerTextStyle(context),
              ),
              const SizedBox(height: 30),
              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: ValueClass.experience.length,
                  itemBuilder: (context, index) {
                    var currentItem = ValueClass.experience[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EducationLeveCard(
                          icons: Icons.sticky_note_2_rounded,
                          fTitle: currentItem.fieldName,
                          subTitle: currentItem.fieldExperience,
                          dicription: currentItem.fieldDiscrption,
                        ),
                        index != ValueClass.experience.length - 1
                            ? const EducationDiviser()
                            : const SizedBox(height: 10),
                      ],
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
