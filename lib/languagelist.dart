import 'package:flutter/material.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:newzler/components/button.dart';

class LanguageListScreen extends StatelessWidget {
  final List<String> languages;

  LanguageListScreen({required this.languages});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Textstyle(
          txt: 'My Language',
          size: 16,
          fontweight: FontWeight.w600,
          clr: black,
        ),
        actions: [
          Button(
            text: 'Done',
            clr: color,
            height: 40,
            width: 77,
            onpress: () {},
            textcolor: textcolor,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(color: Colors.cyan, width: 2),
                  ),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: const Icon(Icons.clear),
                ),
              ),
            ),
            // Wrap the ListView.builder with a SizedBox or Expanded
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.6, // Adjust height as needed
              child: ListView.builder(
                itemCount: languages.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(languages[index]),
                    onTap: () {
                      // Handle language selection
                      Navigator.pop(context, languages[index]);
                    },
                    trailing:const Icon(Icons.check_circle_outlined), 
                  );
                },
              ),
                
            ),
           
          ],
        ),
      ),
    );
  }
}
