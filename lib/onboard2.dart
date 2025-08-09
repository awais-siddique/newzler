import 'package:flutter/material.dart';
import 'package:newzler/signup.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:newzler/components/socialbutton.dart';

class Onboard2 extends StatefulWidget {
  const Onboard2({super.key});

  @override
  State<Onboard2> createState() => _Onboard2State();
}

class _Onboard2State extends State<Onboard2> {
  PageController _pageController = PageController();
  int _currentindex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 96),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentindex = index;
                });
              },
              children: [
                Column(
                  children: [
                    Container(
                      height: 390,
                      width: 390,
                      child: Image.asset(
                        'assets/images/pic1.png',
                      ),
                    ),
                    const Text(
                      'Trending News',
                      style: textStyle,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      height: 390,
                      width: 390,
                      child: Image.asset(
                        'assets/images/pic2.png',
                      ),
                    ),
                    const Text(
                      'React, Save & Share News',
                      style: textStyle,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                Column(
                  children:
                  [
                    Container(
                      height: 390,
                      width: 390,
                      child: Image.asset(
                        'assets/images/pic3.png',
                      ),
                    ),
                    const Text(
                      'Videos & Live News From YouTube',
                      style: textStyle,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      height: 390,
                      width: 390,
                      child: Image.asset(
                        'assets/images/pic4.png',
                      ),
                    ),
                    const Text(
                      'Browse News From Variety Of Categories',
                      style: textStyle,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // SmoothPageIndicator positioned after the PageView to appear below images
          Center(
            child: SmoothPageIndicator(
              
              controller: _pageController,
              count: 4,
              effect: const ExpandingDotsEffect(
                dotHeight: 6,
                dotWidth: 6,
                activeDotColor: color,
              ),
            ),
          ),
          const SizedBox(height: 30), // Adjust spacing if necessary
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Signup()), // Navigate to your main screen
      );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                shadowColor: black,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.email, size: 24,color: Colors.white,),
                  SizedBox(width: 10,),
                  Text('Continue with Email',style:TextStyle(fontSize: 18,fontFamily: 'Poppins',fontWeight: FontWeight.w600,color: Colors.white,))
                ],
              ),
            ),
          ),
          const SizedBox(height: 45),
       const   Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:
         [
            Socialbutton(assetPath: 'assets/images/fb.png'),
             SizedBox(width: 15,),
            Socialbutton(assetPath: 'assets/images/google.png'),
             SizedBox(width: 15,),
            Socialbutton(assetPath: 'assets/images/twitter.png'),
          ],),
          
        ],
      ),
    );
  }
}
