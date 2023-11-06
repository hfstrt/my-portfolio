import 'package:flutter/material.dart';
import 'package:portfolio/constant/colors/const_color.dart';
import 'package:portfolio/constant/style/const_style.dart';
import 'package:portfolio/view/about/AboutPage.dart';
import 'package:portfolio/view/bottombar/bottom_layout.dart';
import 'package:portfolio/view/contact/ContactPage.dart';
import 'package:portfolio/view/education/education.dart';
import 'package:portfolio/view/home/widgets/homeView.dart';
import 'package:portfolio/view/project/projectView.dart';
import 'package:portfolio/view/services/survice.dart';
import 'package:portfolio/view/skild/skill_view.dart';

class DestopView extends StatelessWidget {
  DestopView({super.key});
  final ScrollController _scrollController = ScrollController();

  void _scrollToAboutSection(BuildContext context, hight) {
    final RenderObject? renderObject = context.findRenderObject();
    if (renderObject is RenderBox) {
      _scrollController.animateTo(
        hight,
        duration: const Duration(seconds: 1),
        curve: Curves.ease,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.lightBlue,
      appBar: AppBar(
        toolbarHeight: 90,
        elevation: 0,
        backgroundColor: MyColors.deepBlue,
        title: Text(
          "My Portfolio",
          style: AppTextStyle.headerTextStyle(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              _scrollToAboutSection(context, 900);
            },
            child: Text(
              "About me",
              style: AppTextStyle.actionButtonTextStyle(context),
            ),
          ),
          TextButton(
            onPressed: () {
              _scrollToAboutSection(
                  context, _scrollController.position.maxScrollExtent);
            },
            child: Text(
              "Contact us",
              style: AppTextStyle.actionButtonTextStyle(context),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.03,
              ),
              child: const Column(
                children: [
                  HomeView(
                    divice: 'pc',
                  ),
                  SizedBox(height: 50),
                  AboutPage(divice: 'pc'),
                  SizedBox(height: 50),
                  SkilPage(),
                  SizedBox(height: 50),
                  SurviceCard(),
                  SizedBox(height: 50),
                  EducationPage(),
                  SizedBox(height: 50),
                  ProjectView(),
                  SizedBox(height: 50),
                  ContactPage(),
                  SizedBox(height: 50),
                ],
              ),
            ),
            const BottomLayout(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
