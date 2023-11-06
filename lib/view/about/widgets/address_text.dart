import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';

class AddressText extends StatelessWidget {
  final String title;
  final String Discription;
  const AddressText(
      {super.key, required this.title, required this.Discription});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: <TextSpan>[
          TextSpan(
            text: '$title\n',
            style: AppTextStyle.headerTextStyle(context),
          ),
          TextSpan(
            text: Discription,
            style: AppTextStyle.paraTextStyle(context),
          ),
        ],
      ),
    );
  }
}
