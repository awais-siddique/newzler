import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final VoidCallback onpress;
  final String text;
  final int height;
  final int width;
  final Color? clr;
  final Color? textcolor;
  
   Button( {super.key,
   required this.text,
   required this.onpress,
   required this.height,
   required this.width,
   this.clr,
   this.textcolor,
 
   });

  @override
  
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onpress, child: 
      Text(
      text,style: TextStyle(
      color: textcolor,
      fontFamily: 'Inter',
      fontSize: 18,
      fontWeight: FontWeight.w700
      ),),
    style:ElevatedButton.styleFrom(backgroundColor: clr,) ,
    );
  }
}