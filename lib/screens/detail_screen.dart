import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/item_model.dart';
import '../widgets/comment_tile.dart';

class DetailScreen extends StatelessWidget {
  final int itemId;
  final ApiService _apiService = ApiService();

  DetailScreen({super.key, required this.itemId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Story Details'),
        backgroundColor: Colors.orange,
      ),
      body: FutureBuilder<ItemModel>(
        future: _apiService.fetchItem(itemId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final story = snapshot.data!;

          return CustomScrollView(
            slivers: [
              // Story Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        story.title,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text('by ${story.by} | ${story.score} points',
                          style: const TextStyle(color: Colors.grey)),
                      const Divider(height: 30),
                      const Text('Comments',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              // Comments List
              story.kids.isEmpty
                  ? const SliverToBoxAdapter(
                child: Center(child: Text('No comments yet')),
              )
                  : SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return FutureBuilder<ItemModel>(
                      future: _apiService.fetchItem(story.kids[index]),
                      builder: (context, commentSnapshot) {
                        if (commentSnapshot.hasData) {
                          return CommentTile(comment: commentSnapshot.data!);
                        }
                        return const SizedBox.shrink();
                      },
                    );
                  },
                  childCount: story.kids.length,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}