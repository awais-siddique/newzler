import 'package:flutter/material.dart';
import 'package:newzler/uihelper/global.dart';

class Publisher extends StatefulWidget {
  const Publisher({super.key});

  @override
  State<Publisher> createState() => _PublisherState();
}

class _PublisherState extends State<Publisher> {
     final List<Map<String, dynamic>> items = [
    {'name': 'All Publishers', 'icon': Icons.grid_view, 'selected': false},
    {'name': 'News Nation', 'icon': Icons.newspaper, 'selected': false},
    {'name': 'Times Of India', 'icon': Icons.description, 'selected': false},
    {'name': 'News Nation', 'icon': Icons.newspaper, 'selected': false},
    {'name': 'Gadgets Now', 'icon': Icons.devices_other, 'selected': false},
    {'name': 'India Today', 'icon': Icons.today, 'selected': false},
    {'name': 'Swirlster', 'icon': Icons.swap_horizontal_circle, 'selected': false},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          'My Publisher',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                 TextField(
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: const BorderSide(color: Colors.cyan, width: 2),
                    ),
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.clear),
                  ),
                ),
              
              const SizedBox(height: 20,),
              Textstyle(size: 14, txt: 'Customize news across all categories', fontweight:FontWeight.w600),
              const SizedBox(height: 20,),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.8, // Adjust height as needed
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                    backgroundColor: Colors.grey[200],
                    child: Icon(
                      items[index]['icon'],
                      color: Colors.black,
                    ),
                  ),
                      title:Text(items[index]['name']!),
                      // onTap: () {
                      //    Navigator.pop(context, items[index]['name']);
                      // },
                      trailing:Checkbox(
                    value: items[index]['selected'],
                    onChanged: (value) {
                      setState(() {
                        items[index]['selected'] = value!;
                      });
                    },
                  ),
                    );
                  },
                ),
                  
              ),
             
            ],
          ),
        ),
      ), 
    );
  }
}