import 'package:flutter/material.dart';

class Respnsive extends StatelessWidget {
  final Widget mobile;
  final Widget pc;
  final Widget tab;
  const Respnsive(
      {super.key, required this.mobile, required this.pc, required this.tab});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 500) {
          return mobile;
        } else if (constraints.maxWidth < 1080) {
          return tab;
        } else {
          return pc;
        }
      },
    );
  }
}
