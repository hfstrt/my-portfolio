import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/style/const_style.dart';

class ProjectCardView extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String discription;
  const ProjectCardView(
      {Key? key,
      required this.imageUrl,
      required this.name,
      required this.discription})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            border: Border.all(width: 1, color: MyColors.wight),
            borderRadius: BorderRadius.circular(12)),
        child: Expanded(
          child: Column(children: [
            SizedBox(
              height: 150,
              child: Image(image: AssetImage(imageUrl)),
            ),
            const SizedBox(height: 10),
            const Divider(),
            Text(
              name,
              style: AppTextStyle.headerTextStyle(context),
            ),
            const SizedBox(height: 5),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  discription,
                  style: AppTextStyle.paraTextStyle(context),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
