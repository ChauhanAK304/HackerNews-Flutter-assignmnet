import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../screens/detail_screen.dart';

class StoryTile extends StatelessWidget {
  final ItemModel story;
  final int index;

  const StoryTile({super.key, required this.story, required this.index});

  // Unix timestamp ko "hours ago" mein convert karne ke liye helper
  String _getTimeAgo(int timestamp) {
    final postTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    final now = DateTime.now();
    final difference = now.difference(postTime);

    if (difference.inDays > 0) return '${difference.inDays} days ago';
    if (difference.inHours > 0) return '${difference.inHours} hours ago';
    if (difference.inMinutes > 0) return '${difference.inMinutes} minutes ago';
    return 'just now';
  }

  // URL se domain extract karne ke liye helper
  String _getDomain(String? url) {
    if (url == null || url.isEmpty) return "";
    try {
      return "(${Uri.parse(url).host})";
    } catch (e) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: Text(
          "$index.",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        title: RichText(
          text: TextSpan(
            style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
            children: [
              TextSpan(text: story.title),
              TextSpan(
                text: " ${_getDomain(story.url)}",
                style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.normal),
              ),
            ],
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            '${story.score} points by ${story.by} | ${_getTimeAgo(story.time)} | ${story.descendants ?? 0} comments',
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 20, color: Colors.orange),
        onTap: () {
          // Item tap karne par detail screen khulegi
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(itemId: story.id),
            ),
          );
        },
      ),
    );
  }
}