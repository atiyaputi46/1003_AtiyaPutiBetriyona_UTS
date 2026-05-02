import 'package:flutter/material.dart';
import 'package:uts_1003/models/model_foods.dart';

class PageDetailFoods extends StatelessWidget {
  final Meal food;

  const PageDetailFoods({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(food.strMeal),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
            child: Image.network(
              food.strMealThumb,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.strMeal,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 18, color: Colors.redAccent),
                    const SizedBox(width: 5),
                    Text(
                      food.strArea,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const Text(
                  "Informasi",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 10),
                Text("ID Meal: ${food.idMeal}"),
                Text("Nama Masakan: ${food.strMeal}"),
                Text("Kota Asal: ${food.strArea}"),
                Text("Negara: ${food.strCountry}"),


              ],
            ),
          ),
        ],
      ),
    );
  }
}