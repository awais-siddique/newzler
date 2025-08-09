import 'package:flutter/material.dart';

class Socialbutton extends StatelessWidget {
  final String assetPath;
  const Socialbutton({super.key,required this.assetPath,});

  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
      onPressed: (){},
      style: ElevatedButton.styleFrom(
        
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
              Image.asset(assetPath,)
            
          ],
        ),
        );
  }
}