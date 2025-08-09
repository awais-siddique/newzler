import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/createprofile.dart';
import 'package:newzler/uihelper/global.dart';

class Mobilescreen extends StatefulWidget {
  const Mobilescreen({super.key});

  @override
  State<Mobilescreen> createState() => _MobilescreenState();
}

class _MobilescreenState extends State<Mobilescreen> {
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
                  Textstyle(txt: 'Your mobile number', fontweight: FontWeight.w700, size: 32),
                  
                  const SizedBox(height: 23.5),
                  Column(
                    children: [

                      const SizedBox(height: 20),
                    Row(
          children: [
            Expanded(
              flex: 1,
              child: TextField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: '+91', // Country Code
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: '1234567890',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
                     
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