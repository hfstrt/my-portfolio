import 'package:flutter/material.dart';
import 'package:portfolio/constant/values.dart';

class AvaterView extends StatelessWidget {
  final double size;
  const AvaterView({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: const CircleAvatar(
        backgroundColor: Colors.lightBlue,
        child: Image(image: AssetImage(ValueClass.avaterUrl)),
      ),
    );
  }
}
