import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/components/custombar.dart';
import 'package:newzler/languagelist.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:newzler/welcome.dart';

class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  final List<String> languages = ['English', 'Spanish', 'French', 'German'];
  String? selectedLanguage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Image.asset('assets/images/pic1.png', width: 390, height: 390),
            Align(
              alignment: Alignment.center,
              child: Textstyle(
                size: 14,
                txt: 'Which languages do you prefer to read the news?',
                fontweight: FontWeight.w600,
                align: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () async {
                // Await the result from the LanguageListScreen
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LanguageListScreen(languages: languages),
                  ),
                );

                // Check if the result is not null and is a String
                if (result != null && result is String) {
                  setState(() {
                    selectedLanguage = result; // Update the selected language
                  });
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                decoration: BoxDecoration(
                  border: Border.all(color: black),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Textstyle(
                      size: 16,
                      txt: selectedLanguage ?? 'Language',
                      fontweight: FontWeight.w600,
                      clr: color,
                    ),
                    Image.asset(
                      'assets/images/arrowdown.png',
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(), // This will push the buttons to the bottom
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Button(
                  text: 'Skip',
                  onpress: () {},
                  height: 60,
                  width: 150,
                  textcolor: black,
                ),
                Button(
                  text: 'Done',
                  onpress: () {
                     Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Welcome()), // Navigate to your main screen
      );
                  },
                  height: 60,
                  width: 150,
                  clr: color,
                  textcolor: textcolor,
                ),
              ],
            ),
            const Custombar(),
          ],
        ),
      ),
    );
  }
}