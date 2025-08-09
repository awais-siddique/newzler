import 'package:flutter/material.dart';
import 'package:newzler/changepassword.dart';
import 'package:newzler/profileaccount.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:newzler/createprofile.dart';
import 'package:newzler/createpassword.dart';
class AccountSetting extends StatelessWidget {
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
          txt: 'Account Settings',
          size: 16,
          fontweight: FontWeight.w600,
          clr: black,
        ),
      ),
      body: ListView(
        children: [
          // Profile
          ListTile(
            title: Textstyle(size: 16, txt: 'Profile', fontweight: FontWeight.w500),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to Profile screen
               Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>  Createprofile()), // Navigate to your main screen
      );
            },
          ),
          // Profile Photo
          ListTile(
            title: Textstyle(size: 16, txt: 'Profile Photo', fontweight: FontWeight.w500),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to Profile Photo screen
               Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileAccount()), // Navigate to your main screen
      ); 
            },
          ),
          // Change Password
          ListTile(
            title: Textstyle(size: 16, txt: 'Change Password', fontweight: FontWeight.w500),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to Change Password screen
               Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ChangePassword()), // Navigate to your main screen
                    );
            },
          ),
          // Create Password
          ListTile(
            title: Textstyle(size: 16, txt: 'Create Paassword', fontweight: FontWeight.w500),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to Create Password screen
               Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CreatePassword()), // Navigate to your main screen
                    );
            },
          ),
        
          // Logout
          ListTile(
            title: Textstyle(size: 16, txt: 'Logout', fontweight: FontWeight.w500),
            onTap: () {
              // Perform logout action
            },
          ),
          // Logout From All Devices
          ListTile(
            title: Textstyle(size: 16, txt: 'Logout From All Devices', fontweight: FontWeight.w500),
            onTap: () {
              // Perform logout from all devices action
            },
          ),
        
          // Delete Account
          ListTile(
            title: Textstyle(size: 16, txt: 'Delete Account', fontweight: FontWeight.w500,clr: Colors.red,),
            onTap: () {
              // Handle account deletion
            },
          ),
        ],
      ),
    );
  }
}
