import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/components/formfield.dart';
import 'package:newzler/createprofile.dart';
import 'package:newzler/uihelper/global.dart';

class Emailscreen extends StatefulWidget {
  const Emailscreen({super.key});

  @override
  State<Emailscreen> createState() => _EmailscreenState();
}

class _EmailscreenState extends State<Emailscreen> {
  navigator() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) =>  Createprofile()), // Navigate to your main screen
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(29),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: (){Navigator.pop(context);},
                      child: Image.asset('assets/images/back.png')),
                    Image.asset('assets/images/close.png'),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 13.6),
                  Textstyle(txt: 'Your email address', fontweight: FontWeight.w700, size: 32),
                  
                  const SizedBox(height: 23.5),
                  Column(
                    children: [
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'YOUR CURRENT PASSWORD'),
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'YOUR NEW EMAIL ADDRESS'),
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'CONFIRM YOUR NEW EMAIL ADDRESS'),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: Button(
                          text: 'Update',
                          onpress:(){
                             
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) =>  Createprofile()), // Navigate to your main screen
    );
  
                          },
                          clr: color,
                          height: 60,
                          width: 660,
                          textcolor: textcolor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ]
          ),
        ),
      ),
    );
  }
}