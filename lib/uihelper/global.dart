import 'package:flutter/material.dart';

class Textstyle extends StatelessWidget {

 //Color color=Color(0xFF209CEE);
 //Color black=Color(0xFF27272E);
 //Color textcolor=Color(0xFFFFFFFF);
 final double size;
 final String txt;
 final FontWeight fontweight;
 final Color? clr;
 final TextAlign? align;
 Textstyle({
  super.key,
  required this.size,
  required this.txt,
  required this.fontweight,
  this.clr,
  this.align,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
    textAlign:align,
    style: TextStyle(
      fontSize: size,
      fontFamily: 'Poppins',
      fontWeight: fontweight,
      color: clr,
      
      ),);
  }
}
const Color color=Color(0xFF209CEE);
const Color black=Color(0xFF27272E);
const Color textcolor=Color(0xFFFFFFFF);
const TextStyle textStyle=TextStyle(
  fontFamily: 'Poppins',
  fontWeight: FontWeight.w700,
  fontSize: 24,
);