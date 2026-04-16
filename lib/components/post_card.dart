import 'package:flutter/material.dart';
import '../models/post.dart';

class PostCard extends StatelessWidget {
  // Параметр должен называться именно post
  final Post post;

  const PostCard({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundImage: AssetImage(post.profileImageUrl)),
              const SizedBox(width: 8),
              Text(post.timestamp),
            ],
          ),
          const SizedBox(height: 8),
          Image.asset(post.foodImageUrl),
          const SizedBox(height: 8),
          Text(post.comment),
        ],
      ),
    );
  }
}