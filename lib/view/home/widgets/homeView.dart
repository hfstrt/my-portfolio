import 'package:flutter/material.dart';
import 'package:portfolio/constant/values.dart';
import 'package:portfolio/view/home/widgets/avatar_photo.dart';
import 'package:portfolio/view/home/widgets/name_intro.dart';
import 'package:portfolio/view/home/widgets/skill_card.dart';

class HomeView extends StatelessWidget {
  final String divice;
  const HomeView({super.key, required this.divice});

  @override
  Widget build(BuildContext context) {
    double Wsize = MediaQuery.of(context).size.width;
    int crossAxisCount = Wsize >= 900
        ? 3
        : Wsize >= 580 && Wsize < 900
            ? 2
            : 1;
    double aspectRatio = Wsize >= 1100
        ? 300 / 220
        : Wsize >= 900 && Wsize < 1100
            ? 300 / 300
            : Wsize > 540 && Wsize < 900
                ? 300 / 250
                : Wsize >= 300 && Wsize <= 540
                    ? 300 / 180
                    : 300 / 280;

    if (divice == "tab") {
      return Column(
        children: [
          const SizedBox(height: 50),
          const NameIntro(),
          const SizedBox(height: 50),
          const AvaterView(size: 300),
          const SizedBox(height: 50),
          GridView.builder(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: aspectRatio,
            ),
            itemCount: ValueClass.mainSkill.length,
            itemBuilder: (BuildContext context, int index) {
              var currentData = ValueClass.mainSkill[index];
              return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SkillCard(
                    skillIcon: currentData.icon,
                    title: currentData.fieldName,
                    discription: currentData.fieldDiscrption,
                  ));
            },
          )
        ],
      );
    } else {
      return Column(
        children: [
          const SizedBox(height: 80),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              NameIntro(),
              AvaterView(
                size: 450,
              )
            ],
          ),
          const SizedBox(height: 80),
          GridView.builder(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: aspectRatio,
            ),
            itemCount: ValueClass.mainSkill.length,
            itemBuilder: (BuildContext context, int index) {
              var currentData = ValueClass.mainSkill[index];
              return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SkillCard(
                    skillIcon: currentData.icon,
                    title: currentData.fieldName,
                    discription: currentData.fieldDiscrption,
                  ));
            },
          )
        ],
      );
    }
  }
}
