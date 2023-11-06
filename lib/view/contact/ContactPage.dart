import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';
import 'package:portfolio/view/contact/widgets/forPc.dart';
import 'package:portfolio/view/contact/widgets/forTab.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    double Wsize = MediaQuery.of(context).size.width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(ValueClass.contact, style: AppTextStyle.headerTextStyle(context)),
        Text(ValueClass.contactDis,
            style: AppTextStyle.normalBoldTextStyle(context)),
        const SizedBox(height: 50),
        Wsize <= 720 ? const ContactOnTab() : const ContactOnPc()
      ],
    );
  }
}
