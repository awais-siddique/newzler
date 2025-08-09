import 'dart:io';
import 'package:newzler/accountsetting.dart';
import 'package:newzler/bookmark.dart';
import 'package:newzler/category.dart';
import 'package:newzler/notification.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:newzler/languagelist.dart';
import 'package:newzler/publisher.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:newzler/theme.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  File? _selectedImage;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  final List<String> txt = [
    'Notifications',
    'Theme',
    'My Bookmark',
    'My Publisher',
    'My Language',
    'My Category ',
    'About',
    'Privacy',
    'Terms',
    'Share this App',
    'Rate this App',
    'Follow on Facebook',
    'Follow on Twitter',
    'Follow on Instagram',
    'Account Setting',
  ];

  final List<IconData> icons = [
    Icons.notifications,
    Icons.palette,
    Icons.bookmark,
    Icons.publish,
    Icons.language,
    Icons.category,
    Icons.info,
    Icons.privacy_tip,
    Icons.article,
    Icons.share,
    Icons.star_rate,
    Icons.facebook,
    FontAwesomeIcons.twitter,
    FontAwesomeIcons.instagram,
    Icons.settings,
  ];

  final List<Widget> destinationScreens = [
    NotificationSettingsScreen(),
    ThemeScreen(),
    Bookmark(),
    Publisher(),
    LanguageListScreen(
      languages: ['English', 'Spanish', 'French', 'German'],
    ),
    Category(),
    Placeholder(), // Replace with AboutScreen when implemented
    Placeholder(), // Replace with PrivacyScreen when implemented
    Placeholder(), // Replace with TermsScreen when implemented
    Placeholder(), // Replace with ShareAppScreen when implemented
    Placeholder(), // Replace with RateAppScreen when implemented
    Placeholder(), // Replace with FacebookScreen when implemented
    Placeholder(), // Replace with TwitterScreen when implemented
    Placeholder(), // Replace with InstagramScreen when implemented
    AccountSetting(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 35, 10, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Textstyle(size: 18, txt: 'Account', fontweight: FontWeight.w700),
              Row(
                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: color,
                      backgroundImage: _selectedImage != null
                          ? FileImage(_selectedImage!)
                          : null,
                      child: _selectedImage == null
                          ? Icon(Icons.add_a_photo, size: 20)
                          : null,
                    ),
                  ),
                  Column(
                    children: [
                      Textstyle(
                        size: 18,
                        txt: 'Darrell Chan',
                        fontweight: FontWeight.w600,
                      ),
                      Textstyle(
                        size: 12,
                        txt: '  abc123@example.com',
                        fontweight: FontWeight.w500,
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: ListView.builder(
                  itemCount: txt.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Icon(icons[index], color: black),
                      title: Text(txt[index]),
                      onTap: () {
                        // Logic to skip navigation for certain items
                        if (txt[index] == 'About' ||
                            txt[index] == 'Privacy' ||
                            txt[index] == 'Terms' ||
                            txt[index] == 'Share this App' ||
                            txt[index] == 'Rate this App' ||
                            txt[index] == 'Follow on Facebook' ||
                            txt[index] == 'Follow on Twitter' ||
                            txt[index] == 'Follow on Instagram') {
                          // Do nothing
                          return;
                        }

                        // Navigate for other items
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => destinationScreens[index],
                          ),
                        );
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
