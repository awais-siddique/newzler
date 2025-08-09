import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/createprofile.dart';
import 'package:newzler/uihelper/global.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? selectedGender = 'Male';

  final List<String> genders = ['Male', 'Female', 'Other'];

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
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset('assets/images/back.png'),
                    ),
                    Image.asset('assets/images/close.png'),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 13.6),
                  Textstyle(
                    txt: 'Your Gender',
                    fontweight: FontWeight.w700,
                    size: 32,
                  ),
                  const SizedBox(height: 23.5),
                  Column(
                    children: [
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded( // Wrap DropdownButtonFormField with Expanded
                            child: DropdownButtonFormField<String>(
                              value: selectedGender,
                              onChanged: (value) => setState(() => selectedGender = value),
                              items: genders.map((gender) {
                                return DropdownMenuItem(value: gender, child: Text(gender));
                              }).toList(),
                              decoration: InputDecoration(
                                labelText: 'Gender',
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
                          onpress: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Createprofile()), // Navigate to your main screen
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
            ],
          ),
        ),
      ),
    );
  }
}
