import '../models/restaurant.dart';
import '../models/food_category.dart';
import '../models/post.dart';

class ExploreData {
  final List<Restaurant> restaurants;
  final List<FoodCategory> categories;
  final List<Post> friendPosts;

  ExploreData(this.restaurants, this.categories, this.friendPosts);
}

class MockYummyService {
  Future<ExploreData> getExploreData() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return ExploreData(
      [
        Restaurant(
          id: '1',
          name: 'Taco Place',
          imageUrl: 'assets/images/taco_place.jpg',
          address: '123 Main St, Almaty',
          attributes: 'Mexican • \$\$',
          deliveryTime: '20 min',
          items: [
            Item(
              id: 'm1',
              name: 'Classic Taco',
              description: 'Corn tortilla with beef, onions, and cilantro.',
              imageUrl: 'assets/images/taco.jpg',
              price: 9.99,
            ),
            Item(
              id: 'm2',
              name: 'Guacamole Dip',
              description: 'Fresh avocados with lime and sea salt.',
              imageUrl: 'assets/images/guacamole.jpg',
              price: 5.50,
            ),
            Item(
              id: 'm3',
              name: 'Taco Doritos',
              description: 'Flavor filled with seasoned beef, lettuce, and cheese.',
              imageUrl: 'assets/images/doritos.jpg',
              price: 99.30,
            ),
          ],
        ),
        Restaurant(
          id: '2',
          name: 'Pizza Heaven',
          imageUrl: 'assets/images/pizza.jpg',
          address: '45 Abay Ave, Astana',
          attributes: 'Italian • \$\$\$',
          deliveryTime: '35 min',
          items: [
            Item(
              id: 'p1',
              name: 'Margherita Pizza',
              description: 'Fresh mozzarella, basil, and tomato sauce.',
              imageUrl: 'assets/images/margarita.jpg',
              price: 12.00,
            ),
            Item(
              id: 'p2',
              name: 'Pasta Carbonara',
              description: 'Creamy sauce with pancetta and parmesan.',
              imageUrl: 'assets/images/pasta.jpg',
              price: 14.50,
            ),
          ],
        ),
      ],
      [
        FoodCategory(id: '1', name: 'Burgers', imageUrl: 'assets/images/fastfood.jpg'),
        FoodCategory(id: '2', name: 'Desserts', imageUrl: 'assets/images/dessert.jpg'),
      ],
      [
        Post(
          id: '1',
          profileImageUrl: 'assets/images/kazakh.jpg',
          comment: 'Best food!',
          foodImageUrl: 'assets/images/kazakh.jpg',
          timestamp: '5 mins ago',
        ),
      ],
    );
  }
}