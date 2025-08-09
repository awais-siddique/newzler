import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
//import 'package:share_plus/share_plus.dart'; // Import the share_plus package
import 'package:newzler/uihelper/global.dart';
import 'package:share_plus/share_plus.dart';

class TrendingScreen extends StatefulWidget {
  final Function(bool) onScroll; // Callback to notify the Nav widget

  const TrendingScreen({Key? key, required this.onScroll}) : super(key: key);

  @override
  State<TrendingScreen> createState() => _TrendingScreenState();
}

class _TrendingScreenState extends State<TrendingScreen> {
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, String>> newsFeed = [
    {
      "image": "assets/images/t1.png",
      "title": "A protester carries the Confederate flag after breaching US Capitol security",
      "time": "5 hours ago",
      "source": "News18",
    },
    {
      "image": "assets/images/t2.png",
      "title": "A cricketer raises his bat after reaching a milestone in the game",
      "time": "2 hours ago",
      "source": "News18",
    },
  ];

  final List<String?> reactions = [null, null];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
        widget.onScroll(false); // Notify Nav to hide BottomNavigationBar
      } else if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
        widget.onScroll(true); // Notify Nav to show BottomNavigationBar
      }
    });
  }

  void showReactionsSheet(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildReactionIcon(Icons.thumb_up_alt, "Like", Colors.blue, index),
              _buildReactionIcon(Icons.favorite, "Love", Colors.red, index),
              _buildReactionIcon(Icons.emoji_emotions, "Haha", Colors.yellow, index),
              _buildReactionIcon(Icons.sentiment_dissatisfied, "Sad", Colors.grey, index),
              _buildReactionIcon(Icons.sentiment_very_dissatisfied, "Angry", Colors.red, index),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReactionIcon(IconData icon, String label, Color color, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          reactions[index] = label; // Update reaction for the specific news item
        });
        Navigator.pop(context); // Close bottom sheet
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Textstyle(size: 18, txt: 'Trending', fontweight: FontWeight.w700),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: newsFeed.length,
        itemBuilder: (context, index) {
          final news = newsFeed[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  news['image']!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Textstyle(
                    size: 14,
                    txt: news['title']!,
                    fontweight: FontWeight.w600,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Text(
                        news['time']!,
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.circle, size: 5, color: Colors.grey),
                      const SizedBox(width: 10),
                      Text(
                        news['source']!,
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: reactions[index] == null
                            ? const Icon(Icons.thumb_up_alt_outlined)
                            : _getReactionIcon(reactions[index]!),
                        onPressed: () => showReactionsSheet(context, index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.comment_outlined),
                        onPressed: () {
                          // Handle comments
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.share_outlined),
                        onPressed: () {
                          Share.share(
                            '${news['title']} - Read more from ${news['source']}',
                            subject: 'Check out this news article!',
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Icon _getReactionIcon(String reaction) {
    switch (reaction) {
      case "Like":
        return const Icon(Icons.thumb_up_alt, color: Colors.blue);
      case "Love":
        return const Icon(Icons.favorite, color: Colors.red);
      case "Haha":
        return const Icon(Icons.emoji_emotions, color: Colors.yellow);
      case "Sad":
        return const Icon(Icons.sentiment_dissatisfied, color: Colors.grey);
      case "Angry":
        return const Icon(Icons.sentiment_very_dissatisfied, color: Colors.red);
      default:
        return const Icon(Icons.thumb_up_alt_outlined);
    }
  }
}
