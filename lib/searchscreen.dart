import 'package:flutter/material.dart';
import 'package:newzler/uihelper/global.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<String> recentSearches = ["Biden", "Anderson Cooper", "Trump"];
  List<String> trendingTopics = [
    "Anbazhagan",
    "Biden",
    "Chanels",
    "Isha",
    "Malayalam",
    "Women's Day"
  ];

  void clearRecentSearches() {
    setState(() {
      recentSearches.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        toolbarHeight: 0, // Remove the default AppBar height.
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search bar
              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  hintText: "Search",
                  filled: true,
                  fillColor: Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Recent Searches Section
              if (recentSearches.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                 Textstyle(size: 14, txt: 'Recent Searches', fontweight: FontWeight.w600),
                    IconButton(
                      onPressed: clearRecentSearches,
                      icon: const Icon(Icons.delete, color: Colors.grey),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  children: recentSearches
                      .map(
                        (search) => Chip(
                          label: Text(search),
                          backgroundColor: Colors.grey[200],
                        ),
                      )
                      .toList(),
                ),
              ] else
                const Text(
                  "No recent searches",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),

              const SizedBox(height: 20),

              // Trending Section
              Row(
                children:  [
                  Icon(Icons.trending_up, color: Colors.black),
                  SizedBox(width: 8),
                 Textstyle(size: 14, txt: 'Trending', fontweight: FontWeight.w600),
                ],
              ),
              const SizedBox(height: 16),

              // Trending Topics Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 3, // Adjust width/height ratio
                  ),
                  itemCount: trendingTopics.length,
                  itemBuilder: (context, index) {
                    return Text(
                      trendingTopics[index],
                      style: const TextStyle(fontSize: 14),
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

