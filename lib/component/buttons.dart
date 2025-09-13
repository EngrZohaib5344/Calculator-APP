import 'package:calculator/component/constants.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyButton extends StatelessWidget {
  String title;
  Color mycolors;
  final VoidCallback onpress;
  MyButton({
    super.key,
    required this.title,
    this.mycolors = mycolor1,
    required this.onpress,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.5),
      child: InkWell(
        onTap:onpress,
        child: Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(color: mycolors, shape: BoxShape.circle),
          child: Center(
            child: Text(
              title,
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
          ),
        ),
      ),
    );
  }
}
