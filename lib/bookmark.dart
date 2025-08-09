import 'package:flutter/material.dart';
import 'package:newzler/uihelper/global.dart';

class Bookmark extends StatefulWidget {
  const Bookmark({Key? key}) : super(key: key);

  @override
  State<Bookmark> createState() => _BookmarkState();
}

class _BookmarkState extends State<Bookmark> {
  List<Map<String, String>> bookmarks = [
    {
      "title": "Covid: Dr Scott Atlas - Trump's controversial coronavirus adviser resigns",
      "time": "4 minutes ago",
      "category": "US & Canada",
      "image": "assets/images/news1.png"
    },
    {
      "title": "UNS 1st December 1945 - Singer Bette Midler",
      "time": "4 minutes ago",
      "category": "US & Canada",
      "image": "assets/images/news2.png"
    },
  ];

  // Maintain a selected state for each bookmark
  late List<bool> isSelected;

  @override
  void initState() {
    super.initState();
    // Initialize all checkboxes as unselected
    isSelected = List<bool>.generate(bookmarks.length, (index) => false);
  }

  void deleteSelectedBookmarks() {
    setState(() {
      // Keep only unselected bookmarks
      bookmarks = [
        for (int i = 0; i < bookmarks.length; i++)
          if (!isSelected[i]) bookmarks[i]
      ];
      // Update the isSelected list
      isSelected = List<bool>.generate(bookmarks.length, (index) => false);
    });
  }

  void showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Textstyle(size: 18, txt: 'Are you sure you want to delete from your Bookmark?', fontweight:FontWeight.w500),
        
        actions: [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [     
 TextButton(
            onPressed: () {
              deleteSelectedBookmarks(); // Perform deletion
              Navigator.pop(context); // Close dialog
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
            },
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          ],) 
         
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          "My Bookmark",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          if (bookmarks.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                if (isSelected.contains(true)) {
                  showDeleteDialog(context); // Show dialog to delete selected bookmarks
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("No bookmarks selected for deletion.")),
                  );
                }
              },
            ),
        ],
      ),
      body: bookmarks.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/empty_bookmark.png", // Replace with your empty bookmark image
                    height: 200,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "No bookmarks yet",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: bookmarks.length,
              itemBuilder: (context, index) {
                final bookmark = bookmarks[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 2,
                  child: ListTile(
                    leading: Image.asset(
                      bookmark['image']!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      bookmark['title']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      "${bookmark['time']} | ${bookmark['category']}",
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    trailing: Checkbox(
                      value: isSelected[index],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            isSelected[index] = value;
                          });
                        }
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
