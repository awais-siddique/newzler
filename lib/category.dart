import 'package:flutter/material.dart';
import 'package:newzler/uihelper/global.dart';

class Category extends StatefulWidget {
  @override
  _CategoryState createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  List<Map<String, dynamic>> categories = [
    {'icon': Icons.grid_view, 'label': 'All', 'isSelected': false},
    {'icon': Icons.wb_sunny, 'label': 'Weather', 'isSelected': false},
    {'icon': Icons.business, 'label': 'Business', 'isSelected': true},
    {'icon': Icons.movie, 'label': 'Entmt', 'isSelected': false},
    {'icon': Icons.public, 'label': 'General', 'isSelected': false},
    {'icon': Icons.health_and_safety, 'label': 'Health', 'isSelected': false},
    {'icon': Icons.style, 'label': 'Lifestyle', 'isSelected': false},
    {'icon': Icons.science, 'label': 'Science', 'isSelected': false},
    {'icon': Icons.sports, 'label': 'Sports', 'isSelected': false},
    {'icon': Icons.computer, 'label': 'Tech', 'isSelected': false},
    {'icon': Icons.language, 'label': 'World', 'isSelected': false},
    {'icon': Icons.fastfood, 'label': 'Food', 'isSelected': false},
    {'icon': Icons.flight, 'label': 'Travel', 'isSelected': false},
    {'icon': Icons.videogame_asset, 'label': 'Gaming', 'isSelected': false},
    {'icon': Icons.agriculture, 'label': 'Agriculture', 'isSelected': false},
    {'icon': Icons.whatshot, 'label': 'Weird', 'isSelected': false},
  ];

  void toggleSelection(int index) {
    setState(() {
      categories[index]['isSelected'] = !categories[index]['isSelected'];
    });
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
          txt: 'My Category',
          size: 16,
          fontweight: FontWeight.w600,
          clr: black,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Textstyle(size: 14, txt: 'Customize “My News” category', fontweight:FontWeight.w600),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 3.5,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return GestureDetector(
                    onTap: () => toggleSelection(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: category['isSelected']
                            ? Colors.blue[50]
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: category['isSelected']
                              ? Colors.blue
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Icon(
                            category['icon'],
                            color: category['isSelected']
                                ? Colors.blue
                                : Colors.grey,
                          ),
                          Text(
                            category['label'],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: category['isSelected']
                                  ? Colors.blue
                                  : Colors.black,
                            ),
                          ),
                          Icon(
                            Icons.star,
                            color: category['isSelected']
                                ? Colors.blue
                                : Colors.grey,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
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
