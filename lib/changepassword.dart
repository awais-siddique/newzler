import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/components/formfield.dart';
import 'package:newzler/forgotpassword.dart';
import 'package:newzler/forgotusername.dart';
import 'package:newzler/uihelper/global.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  navigator() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Forgetpassword()), // Navigate to your main screen
    );
  }
username() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Username()), // Navigate to your main screen
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Textstyle(
          txt: 'Account Settings',
          size: 16,
          fontweight: FontWeight.w600,
          clr: black,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(29),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 13.6),
                  Textstyle(txt: 'Change Password', fontweight: FontWeight.w700, size: 32),
                  
                  const SizedBox(height: 23.5),
                  Column(
                    children: [
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'YOUR CURRENT PASSWORD'),
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'YOUR NEW PASSWORD'),
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'CONFIRM YOUR NEW PASSWORD'),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: Button(
                          text: 'Update',
                          onpress:(){
                             
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const Nav()), // Navigate to your main screen
    // );
  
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
              
           // Add some space at the bottom
            ],
          ),
        ),
      ),
    );
  }
}