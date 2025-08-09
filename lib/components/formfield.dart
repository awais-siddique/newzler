import 'package:flutter/material.dart';
import 'package:newzler/uihelper/global.dart';
class Formfield extends StatelessWidget {
  final String lbltxt;
  const Formfield({super.key,required this.lbltxt});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
                decoration:  InputDecoration(
                  labelText: lbltxt,
                  //labelStyle: TextStyle(color: Colors.grey),
                  enabledBorder:const  UnderlineInputBorder(
                    borderSide: BorderSide(color:black),
                  ),),
    ); 
              
  }
}