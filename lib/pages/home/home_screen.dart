import 'package:flutter/material.dart';
import 'package:samora_grill/components/dish.dart';
import 'package:samora_grill/components/popular_dish.dart';
import 'package:samora_grill/components/restaurant.dart';
import 'package:samora_grill/components/restuarant_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final List<Dish> popularDishes = [
      Dish(
        name: 'Margherita Pizza',
        image: 'assets/images/pizza.png',
        description: 'Classic pizza with tomatoes, mozzarella, and basil.',
        price: 8.99,
      ),
      Dish(
        name: 'Cheeseburger',
        image: 'assets/images/burger.png',
        description: 'Juicy beef patty with cheese, lettuce, and tomato.',
        price: 6.49,
      ),
      Dish(
        name: 'Spaghetti Carbonara',
        image: 'assets/images/carbonaro.png',
        description: 'Pasta with eggs, cheese, pancetta, and pepper.',
        price: 10.99,
      ),
      Dish(
        name: 'Steak',
        image: 'assets/images/steak.png',
        description: 'Juicy steak with vegetables and sauce.',
        price: 12.99,
      ),
      Dish(
        name: 'Pasta Alfredo',
        image: 'assets/images/pasta_alfredo.png',
        description: 'Pasta with sauce and cheese.',
        price: 9.99,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 15,
                ),
                child: Row(
                  children: [
                    IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
                    Expanded(
                      child: Container(
                        height: size.height * 0.05,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 10),
                            const Icon(Icons.location_on, color: Colors.orange),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '123 Main St, City',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.arrow_drop_down,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Stack(
                      children: [
                        Positioned(
                          top: 8,
                          right: 4,
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.shopping_bag_outlined,
                            color: Colors.white,
                          ),
                          onPressed: () {},
                        ),
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              '3',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// Search
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
                child: Container(
                  height: size.height * 0.06,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search for dishes or restaurants',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              sectionHeader('All Categories'),

              /// Categories
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  children: const [
                    CategoryItem(icon: Icons.local_pizza, label: 'Pizza'),
                    CategoryItem(icon: Icons.fastfood, label: 'Burgers'),
                    CategoryItem(icon: Icons.ramen_dining, label: 'Noodles'),
                    CategoryItem(icon: Icons.icecream, label: 'Desserts'),
                    CategoryItem(icon: Icons.local_cafe, label: 'Drinks'),
                  ],
                ),
              ),

              /// Popular Dishes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  sectionHeader('Popular Dishes'),
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Row(
                      children: [
                        Text("See All", style: TextStyle(color: Colors.grey)),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 320,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(15),
                  itemCount: popularDishes.length,
                  itemBuilder: (context, index) {
                    return PopularDish(dish: popularDishes[index]);
                  },
                ),
              ),

              /// Restaurants
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  sectionHeader('Restaurants'),
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Row(
                      children: [
                        Text("See All", style: TextStyle(color: Colors.grey)),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 250,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: restaurants.length,
                  itemBuilder: (context, index) {
                    return RestuarantCard(restaurant: restaurants[index]);
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const CategoryItem({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Row(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.orange),
          ),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
