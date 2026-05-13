import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../models/item_model.dart';
import '../services/api_service.dart';

class CommentTile extends StatelessWidget {
  final ItemModel comment;
  final double leftMargin; // Nesting dikhane ke liye margin

  const CommentTile({
    super.key,
    required this.comment,
    this.leftMargin = 16.0
  });

  @override
  Widget build(BuildContext context) {
    if (comment.text == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Current Comment UI
        Container(
          margin: EdgeInsets.only(left: leftMargin, right: 16, top: 8),
          padding: const EdgeInsets.only(left: 12),
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: Colors.orange.shade200, width: 2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(comment.by, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
              Html(data: comment.text ?? ""),
            ],
          ),
        ),

        // Nested Replies (Recursion)
        if (comment.kids.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Column(
              children: comment.kids.map((kidId) {
                return FutureBuilder<ItemModel>(
                  future: ApiService().fetchItem(kidId),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      // Yahan hum wahi widget dubara call kar rahe hain (Recursion)
                      // Margin badha rahe hain taaki reply thoda aage dikhe
                      return CommentTile(
                        comment: snapshot.data!,
                        leftMargin: leftMargin + 16.0,
                      );
                    }
                    return const SizedBox.shrink();
                  },
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}