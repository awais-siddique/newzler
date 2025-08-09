import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/components/formfield.dart';
import 'package:newzler/forgotpassword.dart';
import 'package:newzler/forgotusername.dart';
import 'package:newzler/signup.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:newzler/welcome.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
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
                  Textstyle(txt: 'LogIn', fontweight: FontWeight.w700, size: 32),
                  Image.asset('assets/images/frame.png'),
                  const SizedBox(height: 23.5),
                  Column(
                    children: [
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'YOUR Email/Username'),
                      const SizedBox(height: 20),
                      Formfield(lbltxt: 'YOUR PASSWORD'),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: Button(
                          text: 'Login',
                          onpress:(){
                             
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Welcome()), // Navigate to your main screen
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
              const SizedBox(height: 230), // Add some space before the footer
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: navigator,
                      child: Textstyle(txt: "Forgot your password?", size: 13, fontweight: FontWeight.w600)),
                    GestureDetector(
                      onTap: username,
                      child: Textstyle(txt: "Forgot your username?", size: 13, fontweight: FontWeight.w600)),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Textstyle(txt: "Don't have an account? ", size: 13, fontweight: FontWeight.w600),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const Signup()), // Navigate to your main screen
                      );
                    },
                    child: Textstyle(size: 13, txt: 'Sign Up', fontweight: FontWeight.w600, clr: color),
                  ),
                ],
              ),
              const SizedBox(height: 20), // Add some space at the bottom
            ],
          ),
        ),
      ),
    );
  }
}