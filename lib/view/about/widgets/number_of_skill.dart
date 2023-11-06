import 'package:flutter/cupertino.dart';
import 'package:portfolio/constant/values.dart';
import 'package:portfolio/view/about/widgets/card.dart';

class NumberOfProjectCard extends StatelessWidget {
  const NumberOfProjectCard({super.key});

  @override
  Widget build(BuildContext context) {
    double Wsize = MediaQuery.of(context).size.width;
    int crossAxisCount = Wsize >= 1080
        ? 4
        : Wsize >= 700 && Wsize < 1080
            ? 3
            : Wsize >= 400 && Wsize < 700
                ? 2
                : 1;

    double sspectRatio = 100 / 55;
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: sspectRatio,
      ),
      itemCount: ValueClass.numberOfProject.length,
      itemBuilder: (BuildContext context, int index) {
        var currentProject = ValueClass.numberOfProject[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ViewCard(
            numbe: currentProject.total,
            sTitle: currentProject.secondTitle,
            fTitle: currentProject.firestTitle,
          ),
        );
      },
    );
  }
}
