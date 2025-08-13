import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Restaurant List",
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Restaurants',
            style: TextStyle(letterSpacing: 2),
          ),
          centerTitle: true,
          backgroundColor: Colors.deepOrange,
        ),
        body: ListView(
          children: const [
            RestaurantItem(
              name: "Spice Villa",
              cuisine: "Indian",
              rating: 4.5,
              image: 'assets/images/spice_villa.jpg',
            ),
            RestaurantItem(
              name: "Ocean Breeze",
              cuisine: "Seafood",
              rating: 4.7,
              image: 'assets/images/ocean_breeze.jpg',
            ),
            RestaurantItem(
              name: "Pasta Palace",
              cuisine: "Italian",
              rating: 4.3,
              image: 'assets/images/pasta_palace.jpg',
            ),
            RestaurantItem(
              name: "Green Garden",
              cuisine: "Vegan",
              rating: 4.6,
              image: 'assets/images/green_garden.jpg',
            ),
          ],
        ),
      ),
    );
  }
}

class RestaurantItem extends StatelessWidget {
  final String name;
  final String cuisine;
  final double rating;
  final String image;

  const RestaurantItem({
    super.key,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            image,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(
          "$cuisine • ⭐ $rating",
          style: TextStyle(color: Colors.grey[700]),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Opening $name menu...")),
          );
        },
      ),
    );
  }
}
