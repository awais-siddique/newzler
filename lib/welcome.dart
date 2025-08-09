import 'package:flutter/material.dart';
import 'package:newzler/nav.dart';
import 'package:newzler/uihelper/global.dart';
class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
        Image.asset('assets/images/welcome.png',height:390 ,width: 390,),
          Padding(
            padding: const EdgeInsets.only(top: 47,left: 24),
            child: Container(
              alignment: Alignment.topLeft,
              height: 248,
              width: 342,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Text('Welcome, Darrell',
                  style:TextStyle(color: Colors.cyan[400],
                  ),
                textAlign: TextAlign.left,
                  ),
                   const Text('Enjoy our best news engine experience ever.',
                  style:TextStyle(color: Colors.black,
                  fontSize: 40,
                  
                  fontWeight: FontWeight.bold,
                  ),
                textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5,),
                  ElevatedButton(onPressed: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context) => const Nav()));

                  }, 
                  child: Text('Let’s Start',style: TextStyle(color: Colors.white),),
                  style: ButtonStyle(
                  backgroundColor:const  WidgetStatePropertyAll(
                    color
                    ),
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)))
                  ),
                  )
                ],
              ),
            ),
          )
        ]
      ),
    );
  }
}