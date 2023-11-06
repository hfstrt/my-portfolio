import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/constant/values.dart';
import 'package:url_launcher/url_launcher.dart';

class NameIntro extends StatelessWidget {
  const NameIntro({super.key});

  @override
  Widget build(BuildContext context) {
    double Wsize = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          ValueClass.intro,
          style: AppTextStyle.normalBoldTextStyle(context),
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          ValueClass.name,
          style: AppTextStyle.nameTextStyle(context)
              .copyWith(fontSize: Wsize > 400 ? 48 : 40),
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(ValueClass.myPes,
                style: AppTextStyle.normalBoldTextStyle(context)),
            AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText(ValueClass.myFlutter,
                    cursor: ValueClass.curser,
                    textStyle: AppTextStyle.normalBoldTextStyle(context)),
                TypewriterAnimatedText(ValueClass.myAndroid,
                    cursor: ValueClass.curser,
                    textStyle: AppTextStyle.normalBoldTextStyle(context)),
              ],
              isRepeatingAnimation: true,
              totalRepeatCount: 50,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 55,
              width: 55,
              child: IconButton(
                onPressed: () => _launchURLBrowser(ValueClass.linkdinUrl),
                icon: SvgPicture.asset(ValueClass.linkdin),
              ),
            ),
            SizedBox(
              height: 55,
              width: 55,
              child: IconButton(
                onPressed: () => _launchURLBrowser(ValueClass.gitUrl),
                icon: SvgPicture.asset(ValueClass.git),
              ),
            ),
            SizedBox(
              height: 55,
              width: 55,
              child: IconButton(
                onPressed: () => _launchURLBrowser(ValueClass.instraUrl),
                icon: SvgPicture.asset(ValueClass.instra),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => _launchURLBrowser(ValueClass.resumeFolder),
          style: ElevatedButton.styleFrom(
              backgroundColor: MyColors.seeBlue,
              minimumSize: const Size(200, 55)),
          child: const Text("Download CV"),
        )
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
