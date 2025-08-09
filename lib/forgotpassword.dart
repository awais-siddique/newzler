import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/components/formfield.dart';
import 'package:newzler/recover.dart';
import 'package:newzler/uihelper/global.dart';

class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
   navigator() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Recover()), // Navigate to your main screen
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
                  Textstyle(txt: 'Forgot your password?', fontweight: FontWeight.w700, size: 32),
                   const SizedBox(height: 10),
                  Image.asset('assets/images/f3.png'),
                  const SizedBox(height: 23.5),
                  Column(
                    children: [
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'YOUR Email'),
                      const SizedBox(height: 20),
                      
                      SizedBox(
                        width: double.infinity,
                        child: Button(
                          text: 'Recover',
                          onpress: navigator,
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
             
              // Add some space at the bottom
            ],
          ),
        ),
      ),
      
    );
  }
}