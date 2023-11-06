import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';

import 'widget/survice_card_view.dart';

class SurviceCard extends StatelessWidget {
  const SurviceCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double Wsize = MediaQuery.of(context).size.width;
    int crossAxisCount = Wsize >= 780
        ? 3
        : Wsize >= 551 && Wsize < 780
            ? 2
            : 1;

    double aspectRatio = Wsize >= 1100
        ? 200 / 140
        : Wsize >= 780 && Wsize < 1100
            ? 200 / 220
            : Wsize >= 551 && Wsize < 780
                ? 200 / 200
                : Wsize >= 480 && Wsize < 551
                    ? 200 / 120
                    : 200 / 120;

    return Column(
      children: [
        Center(
          child: Text(
            "Survice",
            style: AppTextStyle.headerTextStyle(context),
          ),
        ),
        Text(
          ValueClass.aboutMySurvice,
          style: AppTextStyle.normalBoldTextStyle(context),
        ),
        const SizedBox(
          height: 40,
        ),
        GridView.builder(
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount, childAspectRatio: aspectRatio),
          itemCount: ValueClass.myClientList.length,
          itemBuilder: (BuildContext context, int index) {
            var currentOffer = ValueClass.myClientList[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SurviceCardView(
                skillIcon: currentOffer.icon,
                title: currentOffer.title,
                discription: currentOffer.discription,
              ),
            );
          },
        ),
      ],
    );
  }
}
