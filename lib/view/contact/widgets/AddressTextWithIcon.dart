import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/style/const_style.dart';

class AddressWithIconCardView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String dis;
  const AddressWithIconCardView(
      {super.key, required this.icon, required this.title, required this.dis});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: MyColors.seeBlue,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
          ),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.headerTextStyle(context),
            ),
            Text(
              dis,
              style: AppTextStyle.paraTextStyle(context),
            )
          ],
        )
      ],
    );
  }
}
