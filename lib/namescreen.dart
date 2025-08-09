import 'package:flutter/material.dart';
import 'package:newzler/components/formfield.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/createprofile.dart';
import 'package:newzler/uihelper/global.dart';

class NameScreen extends StatefulWidget {
  const NameScreen({super.key});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  bool isChecked=false;
   navigator (){Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Createprofile()), // Navigate to your main screen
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
                 Textstyle(txt: 'Your Name', fontweight: FontWeight.w700,size: 32,),
                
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
                      
                     
                        const SizedBox(height: 20,),
                      SizedBox(
                        width: double.infinity,
                        child: Button(text:'Update',onpress: navigator,clr: color,height: 60,width: 660,textcolor: textcolor,))
                    ],
                  ),
                ],
              ),
                const SizedBox(height: 20,),
            
        
                  
                      
                    
          ],)
            
            
           
          ),
          
        ),

      );
    
  }
}
