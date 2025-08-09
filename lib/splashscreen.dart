import 'dart:async';
import 'package:flutter/material.dart';
import 'package:newzler/components/custombar.dart';
import 'package:newzler/onbboard1.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
   void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onbboard1()), // Navigate to your main screen
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.white, 
      body: Stack(
       // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          SizedBox(height: 260,),
          Center(
            child: Image.asset(
              'assets/images/icon.png', 
              width: 144, 
              height: 144,
            ),
            
          ),
          
            
                
                Padding(
                  padding: const EdgeInsets.only(top:464, left: 12),
                  child: Container(
                  
                  height: 120,
                  width: 366,
                  alignment: Alignment.center,
                  child:const Text('Newzler',
                  style: TextStyle(
                  
                  fontWeight: FontWeight.w400,
                  fontSize: 36,
                  fontFamily: 'Quando',
                  
                  ),
                  textAlign: TextAlign.center,
                  )
                  
                  ),
                ),
               
                  
                    Align(
                    alignment: Alignment.bottomCenter,  
                      child: Padding(
                        padding: const EdgeInsets.only(bottom:42),
                        child: Container(
                          height:36,
                          width:36,
                           child: CircularProgressIndicator()),
                      ),
                      
                    ),
                    Align(
                    alignment: Alignment.bottomCenter,  
                      child: Padding(
                        padding: const EdgeInsets.only(bottom:8),
                        child: const Custombar(),
                      ),
                      
                    ),
               
                ],
      ),
    );
  }
}