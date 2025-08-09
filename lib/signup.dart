import 'package:flutter/material.dart';
import 'package:newzler/confirmemail.dart';
import 'package:newzler/components/formfield.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/login.dart';
import 'package:newzler/uihelper/global.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool isChecked=false;
   navigator (){Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Confirmemail()), // Navigate to your main screen
      );}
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
                 Textstyle(txt: 'SignUp', fontweight: FontWeight.w700,size: 32,),
                  Image.asset('assets/images/frame.png'),
                  const SizedBox(height: 23.5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     Textstyle(txt: 'YOUR FIRST NAME', size: 10,fontweight: FontWeight.w700,),
                      Padding(
                        padding: const EdgeInsets.only(right: 60),
                        child:  Textstyle(txt: 'YOUR LAST NAME', size: 10,fontweight: FontWeight.w700,),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Ensure no Expanded here inside the Formfield
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Formfield(lbltxt: 'FirstName'),
                        ),
                      ),
                      Expanded(
                        child: Formfield(lbltxt: 'LastName'),
                      ),
                    ],
                  ),
                  // Removed outer Expanded
                  Column(
                    children: [
                      SizedBox(height: 20,),
                      Formfield(lbltxt: 'CHOOSE YOUR USERNAME'),
                      SizedBox(height: 20,),
                      Formfield(lbltxt: 'YOUR EMAIL'),
                      SizedBox(height: 20,),
                      Formfield(lbltxt: 'YOUR PASSWORD'),
                      SizedBox(height: 20,),
                      Row(children: [
                       GestureDetector(
                  onTap: () {
                    setState(() {
                      isChecked = !isChecked;
                    });
                  }, 
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isChecked ? color : Colors.grey,
                        width: 2,
                      ),
                      color: isChecked ? color : Colors.transparent,
                    ),    child: isChecked
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: Colors.white,
                          )
                        : null, ),),
                      const SizedBox(height: 20,),
                      
                         SizedBox(width: 5,),
                      Expanded(child: Textstyle(
                        txt: 'I agree to the Newzler Terms of Service and Privacy Policy',
                        size: 8.5,
                        
                        fontweight:FontWeight.w500,
                        ),
                      )
                      ],),
                        const SizedBox(height: 20,),
                      SizedBox(
                        width: double.infinity,
                        child: Button(text:'Signup',onpress: navigator,clr: color,height: 60,width: 660,textcolor: textcolor,))
                    ],
                  ),
                ],
              ),
                const SizedBox(height: 20,),
              Row(
                
                mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Textstyle(txt: 'Already have an account? ',size: 13,fontweight: FontWeight.w600,),
                GestureDetector(onTap: (){Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Login()), // Navigate to your main screen
      );},child: Textstyle(size: 13, txt: 'Login', fontweight: FontWeight.w600,clr: color,),)
              ],),
        
                  
                      
                    
          ],)
            
            
           
          ),
          
        ),

      );
    
  }
}
