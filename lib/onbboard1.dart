import 'package:flutter/material.dart';
import 'package:newzler/onboard2.dart';
import 'package:newzler/uihelper/global.dart';
class Onbboard1 extends StatefulWidget {
  const Onbboard1({super.key});

  @override
  State<Onbboard1> createState() => _Onbboard1State();
}

class _Onbboard1State extends State<Onbboard1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.topLeft,
        children: [
          Container(
            height: 390 ,
            width: 390,
            child: Image.asset(
              'assets/images/pic.png',
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 470,left: 24),
            child: Container(
              alignment: Alignment.topLeft,
              height: 248,
              width: 342,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Text('Discover Daily news',
                  style:TextStyle(color: Colors.cyan[400],
                  ),
                textAlign: TextAlign.left,
                  ),
                   const Text('We bring you closer to the news.',
                  style:TextStyle(color: Colors.black,
                  fontSize: 40,
                  
                  fontWeight: FontWeight.bold,
                  ),
                textAlign: TextAlign.left,
                  ),
                  ElevatedButton(onPressed: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context) => const Onboard2()));

                  }, 
                  child: Text('Get Started',style: TextStyle(color: Colors.white),),
                  style: ButtonStyle(
                  backgroundColor:const  WidgetStatePropertyAll(
                    color
                    ),
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)))
                  ),)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}