import 'package:flutter/material.dart';
import 'package:weather_icons/weather_icons.dart';

final categoryIcon = {
  Category.breakfast: WeatherIcons.sunrise,
  Category.lunch: Icons.restaurant,
  Category.snacks: Icons.local_pizza,
  Category.dinner: WeatherIcons.night_alt_partly_cloudy,
};

enum Category { breakfast, lunch, snacks, dinner }

class Gain {
  Gain({
    required this.amountInGram,
    required this.foodTime,
    required this.itemName,
    required this.proteinPerGram,
  });

  final String itemName;
  final double proteinPerGram;
  final double amountInGram;
  final Category foodTime;
}
