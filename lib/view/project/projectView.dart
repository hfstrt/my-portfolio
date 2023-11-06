import 'package:flutter/material.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';
import 'package:url_launcher/url_launcher.dart';
import 'widgets/projectCard.dart';

class ProjectView extends StatelessWidget {
  const ProjectView({super.key});

  @override
  Widget build(BuildContext context) {
    double Wsize = MediaQuery.of(context).size.width;
    int crossAxisCount = Wsize >= 1000
        ? 3
        : Wsize >= 720 && Wsize < 1000
            ? 2
            : 1;
    return Column(
      children: [
        Text(ValueClass.project, style: AppTextStyle.headerTextStyle(context)),
        Text(ValueClass.projectDic,
            style: AppTextStyle.normalBoldTextStyle(context)),
        GridView.count(
          shrinkWrap: true,
          crossAxisCount: crossAxisCount,
          children: List.generate(ValueClass.projectList.length, (index) {
            var currentItem = ValueClass.projectList[index];
            return GestureDetector(
              onTap: () => _launchURLBrowser(currentItem.projectGitUrl),
              child: ProjectCardView(
                  imageUrl: currentItem.projectImage,
                  name: currentItem.projectName,
                  discription: currentItem.projectDiscription),
            );
          }),
        ),
      ],
    );
  }

  _launchURLBrowser(String urlString) async {
    var url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
