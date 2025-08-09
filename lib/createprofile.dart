import 'package:flutter/material.dart';
import 'package:newzler/gender.dart';
import 'package:newzler/namescreen.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:newzler/birthday.dart';
import 'package:newzler/country.dart';
import 'package:newzler/mobilescreen.dart';
import 'package:newzler/emailscreen.dart';
class Createprofile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
         leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Textstyle(
          txt: 'Account Settings',
          size: 16,
          fontweight: FontWeight.w600,
          clr: black,
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          SizedBox(height: 16),
          Text(
            'Profile',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          buildNavigationItem(context, 'Name', 'Darrell Chan', NameScreen()),
          buildNavigationItem(context, 'Email Address', 'abc123@example.com', Emailscreen()),
          buildNavigationItem(context, 'Mobile Number', '+91-1234567890', Mobilescreen()),
          buildNavigationItem(context, 'Birthday', 'December 8, 1990', BirthdayScreen()),
          buildNavigationItem(context, 'Gender', 'Male', GenderScreen()),
          buildNavigationItem(context, 'Country', 'India (भारत)', CountryScreen()),
          buildNavigationItem(context, 'Timezone', 'Asia/Kolkata'),
          buildNavigationItem(context, 'Last Login', 'January 18, 2021 02:32 PM'),
          buildNavigationItem(context, 'Member Since', 'January 18, 2021'),
        ],
      ),
    );
  }

  Widget buildNavigationItem(
    BuildContext context,
    String title,
    String value,
    [
    Widget? destinationScreen,]
  ) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title.toUpperCase(),
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          subtitle: Text(
            value,
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          trailing: destinationScreen != null
              ? Icon(Icons.chevron_right, color: Colors.grey)
              : null,
          onTap:destinationScreen != null
              ? () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => destinationScreen,
              ),
            );
          }
          : null,
        ),
        Divider(height: 1, thickness: 0.5),
      ],
    );
  }
}