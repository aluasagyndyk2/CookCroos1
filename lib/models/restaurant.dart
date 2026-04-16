class Item {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double price;

  Item({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
  });
}

class Restaurant {
  final String id;
  final String imageUrl;
  final String name;
  final String attributes;
  final String address;
  final String deliveryTime;
  final List<Item> items;

  Restaurant({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.attributes,
    required this.address,
    required this.deliveryTime,
    required this.items,
  });
}