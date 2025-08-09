import 'dart:io';
import 'package:flutter/material.dart';
import 'package:newzler/components/button.dart';
import 'package:newzler/uihelper/global.dart';
import 'package:image_picker/image_picker.dart';
class ProfileAccount extends StatefulWidget {
  const ProfileAccount({super.key});

  @override
  State<ProfileAccount> createState() => _ProfileAccountState();
}

class _ProfileAccountState extends State<ProfileAccount> {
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
              child: Button(text: 'Update', onpress: (){
                  
                }, height: 60, width: 330, clr: color,textcolor: textcolor,),
            ),
              const SizedBox(height: 10,),
              SizedBox(
              width: double.infinity,
              child: Button(text: 'remove', onpress: (){}, height: 60, width: 330,textcolor: black,)),
            
             ])) ,
    );
  }
}