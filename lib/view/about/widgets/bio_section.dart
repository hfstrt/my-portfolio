import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';
import 'package:portfolio/view/about/widgets/address_text.dart';

class BioView extends StatelessWidget {
  const BioView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
        ],
      ),
    );
  }
}
