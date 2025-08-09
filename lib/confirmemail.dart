import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/profile.dart';

import 'package:newzler/uihelper/global.dart';

class Confirmemail extends StatefulWidget {
  const Confirmemail({super.key});

  @override
  State<Confirmemail> createState() => _ConfirmemailState();
}

class _ConfirmemailState extends State<Confirmemail> {
  TextEditingController _codeController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(30,68,10,0),
        
          child: Column(
           
            crossAxisAlignment: CrossAxisAlignment.start,
            children:  [
            Textstyle(txt: 'Confirm your email address',size: 31,fontweight: FontWeight.w600,),
            const SizedBox(height: 32,),
            Textstyle(txt: 'CONFIRMATION CODE',size:  10,fontweight: FontWeight.w700,),
               const SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: TextField(
                controller: _codeController,
                decoration: InputDecoration(
                  labelText: 'Verification Code',
                  
                ),
                keyboardType: TextInputType.number,
                maxLength: 5,
              ),
            ),
            const SizedBox(height: 10,),
            Textstyle(txt: 'Please check your email svarup03@gmail.com to confirm your registration',size:  11,fontweight: FontWeight.w600,),
            const SizedBox(height: 25,),
            SizedBox(
              width: double.infinity,
              child: Button(text: 'Continue', onpress: (){
                 Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Profile()), // Navigate to your main screen
      );
              }, height: 60, width: 330, clr: color,textcolor: textcolor,)
              ),
              const SizedBox(height: 10,),
              SizedBox(
              width: double.infinity,
              child: Button(text: 'Resend', onpress: (){}, height: 60, width: 330,textcolor: black,)), 

            
          ],),
          
        
      ),
    );
  }
}