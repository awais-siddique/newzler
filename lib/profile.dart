import 'dart:io';

import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/language.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:image_picker/image_picker.dart';
class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Padding(
        padding: const EdgeInsets.fromLTRB(30,68,10,0),
        
          child: Column(
           
            crossAxisAlignment: CrossAxisAlignment.start,
            children:  [
            Textstyle(txt: 'How you will appear?',size: 32,fontweight: FontWeight.w600,),
            const SizedBox(height: 100,),
            GestureDetector(
              onTap: _pickImage,
              child: Align(
                alignment: Alignment.center,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: color,
                  backgroundImage:
                      _selectedImage != null ? FileImage(_selectedImage!) : null,
                  child: _selectedImage == null
                      ? Icon(Icons.add_a_photo, size: 40)
                      : null,
                ),
              ),
            ),
             SizedBox(height: 120),
            SizedBox(
              width: double.infinity,
              child: Button(text: 'Continue', onpress: (){
                   Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Language()), // Navigate to your main screen
                    );
                }, height: 60, width: 330, clr: color,textcolor: textcolor,),
            ),
              const SizedBox(height: 10,),
              SizedBox(
              width: double.infinity,
              child: Button(text: 'Skip', onpress: (){}, height: 60, width: 330,textcolor: black,)),
            
             ])) ,
    );
  }
}