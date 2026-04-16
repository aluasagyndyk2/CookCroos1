import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import 'restaurant_landscape_card.dart';

// ПРОВЕРЬ ЭТУ СТРОКУ: буквы R и S должны быть заглавными
class RestaurantSection extends StatelessWidget {
  final List<Restaurant> restaurants;

  const RestaurantSection({
    super.key,
    required this.restaurants,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 16, top: 16, bottom: 8),
          child: Text(
            'Food near me',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: restaurants.length,
            itemBuilder: (context, index) {
              return RestaurantLandscapeCard(restaurant: restaurants[index]);
            },
          ),
        ),
      ],
    );
  }
}