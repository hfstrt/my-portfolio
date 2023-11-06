import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';
import 'package:portfolio/view/about/widgets/bio_section.dart';
import 'package:portfolio/view/about/widgets/number_of_skill.dart';

import 'widgets/address_text.dart';

class AboutPage extends StatelessWidget {
  final String divice;
  const AboutPage({Key? key, required this.divice}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (divice == 'tab') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
              child: Text(
            "About me",
            style: AppTextStyle.headerTextStyle(context),
          )),
          Text(ValueClass.myPassion,
              style: AppTextStyle.normalBoldTextStyle(context)),
          const SizedBox(
            height: 20,
          ),
          const SizedBox(
            height: 305,
            child: Image(image: AssetImage(ValueClass.aboutImage)),
          ),
          const SizedBox(
            height: 30,
          ),
          Text("My Bio", style: AppTextStyle.normalBoldTextStyle(context)),
          const SizedBox(
            height: 10,
          ),
          Text(ValueClass.myBio, style: AppTextStyle.paraTextStyle(context)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.only(
                      top: 30, bottom: 30, left: 20, right: 20),
                  decoration: BoxDecoration(
                      border: Border.all(color: MyColors.wight, width: 1)),
                  child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AddressText(
                          title: "Name",
                          Discription: "Ankit Kumar",
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        AddressText(
                          title: "Contact No",
                          Discription: "+91 9060043860",
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        AddressText(
                          title: "Eamil ID",
                          Discription: "ankitk31r@gmail.com",
                        ),
                      ]),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.only(
                      top: 30, bottom: 30, left: 20, right: 20),
                  decoration: BoxDecoration(
                      border: Border.all(color: MyColors.wight, width: 1)),
                  child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AddressText(
                          title: "Address",
                          Discription: "Aurangabad,Bihar (824101)",
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        AddressText(
                          title: "DOB",
                          Discription: "08/11/2001",
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        AddressText(
                          title: "Freelancer",
                          Discription: "Available",
                        ),
                      ]),
                ),
              )
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          const NumberOfProjectCard(),
        ],
      );
    } else {
      return Column(
        children: [
          Center(
              child: Text(
            "About me",
            style: AppTextStyle.headerTextStyle(context),
          )),
          Text(
            ValueClass.myPassion,
            style: AppTextStyle.normalBoldTextStyle(context),
          ),
          const SizedBox(
            height: 20,
          ),
          const Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 450,
                  child: Image(image: AssetImage(ValueClass.aboutImage)),
                ),
              ),
              BioView()
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          const NumberOfProjectCard(),
        ],
      );
    }
  }
}
