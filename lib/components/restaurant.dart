class Restaurant {
  final String name;
  final String imageUrl;
  final double rating;
  final String cuisine;

  Restaurant({
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.cuisine,
  });
}

//  List of sample restaurants
final List<Restaurant> restaurants = [
  Restaurant(
    name: 'The Gourmet Kitchen',
    imageUrl: 'assets/images/itslian.jpg',
    rating: 4.5,
    cuisine: 'Italian',
  ),
  Restaurant(
    name: 'Sushi World',
    imageUrl: 'assets/images/japanese.jpg',
    rating: 4.7,
    cuisine: 'Japanese',
  ),
  Restaurant(
    name: 'Spice Route',
    imageUrl: 'assets/images/indian.jpg',
    rating: 4.3,
    cuisine: 'Indian',
  ),
  Restaurant(
    name: 'Burger Hub',
    imageUrl: 'assets/images/restaurant_1.jpg',
    rating: 4.0,
    cuisine: 'American',
  ),
];
