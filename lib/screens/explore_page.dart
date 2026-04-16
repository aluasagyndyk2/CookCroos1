import 'package:flutter/material.dart';
import '../api/mock_yummy_service.dart';
import '../components/restaurant_section.dart';
import '../components/category_section.dart';
import '../components/post_section.dart';

class ExplorePage extends StatelessWidget {
  ExplorePage({super.key});
  final MockYummyService mockService = MockYummyService();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ExploreData>(
      future: mockService.getExploreData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: Text('No data available'));
        }
        final data = snapshot.data!;
        return ListView(
          children: [
            RestaurantSection(restaurants: data.restaurants),
            const SizedBox(height: 16),
            CategorySection(categories: data.categories),
            const SizedBox(height: 16),
            PostSection(posts: data.friendPosts),
            const SizedBox(height: 32),
          ],
        );
      },
    );
  }
}