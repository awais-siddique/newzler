import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/createprofile.dart';
import 'package:newzler/uihelper/global.dart';

class BirthdayScreen extends StatefulWidget {
  const BirthdayScreen({super.key});

  @override
  State<BirthdayScreen> createState() => _BirthdayScreenState();
}

class _BirthdayScreenState extends State<BirthdayScreen> {
  navigator() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) =>  Createprofile()), // Navigate to your main screen
    );
  }
  String? selectedDay = '01';
  String? selectedMonth = 'January';
  String? selectedYear = '2021';

  final List<String> days = List.generate(31, (index) => (index + 1).toString().padLeft(2, '0'));
  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];
  final List<String> years = List.generate(100, (index) => (2021 - index).toString());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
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
                  Textstyle(txt: 'Your birthday', fontweight: FontWeight.w700, size: 32),
                  
                  const SizedBox(height: 23.5),
                  Column(
                    children: [

                      const SizedBox(height: 20),
                   Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: selectedDay,
                onChanged: (value) => setState(() => selectedDay = value),
                items: days.map((day) {
                  return DropdownMenuItem(value: day, child: Text(day));
                }).toList(),
                decoration: InputDecoration(labelText: 'Day'),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: selectedMonth,
                onChanged: (value) => setState(() => selectedMonth = value),
                items: months.map((month) {
                  return DropdownMenuItem(value: month, child: Text(month));
                }).toList(),
                decoration: InputDecoration(labelText: 'Month'),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: selectedYear,
                onChanged: (value) => setState(() => selectedYear = value),
                items: years.map((year) {
                  return DropdownMenuItem(value: year, child: Text(year));
                }).toList(),
                decoration: InputDecoration(labelText: 'Year'),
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