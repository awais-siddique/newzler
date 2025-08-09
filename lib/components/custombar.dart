import 'package:flutter/material.dart';

class Custombar extends StatelessWidget {
  const Custombar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      width: 390, 
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/bar.png'), 
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}