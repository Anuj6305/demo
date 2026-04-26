import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class Recipe {
  final String title;
  final String image;
  final String sharedBy;
  final String time;
  final String category;
  final int likes;
  final int comments;

  Recipe({
    required this.title,
    required this.image,
    required this.sharedBy,
    required this.time,
    required this.category,
    required this.likes,
    required this.comments,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json['title'],
      image: json['image'],
      sharedBy: json['sharedBy'],
      time: json['time'],
      category: json['category'],
      likes: json['likes'],
      comments: json['comments'],
    );
  }
}

class StoryModel {
  final String name;
  final String date;
  final String title;
  final String description;
  final List<String> tags;
  final int likes;
  final int comments;
  final String category;
  final String avatarUrl;

  StoryModel({
    required this.name,
    required this.date,
    required this.title,
    required this.description,
    required this.tags,
    required this.likes,
    required this.comments,
    required this.category,
    required this.avatarUrl,
  });
}

class HomeController extends GetxController {
  final recipes = <Recipe>[].obs;

  final List<StoryModel> stories = [
    StoryModel(
      name: "Olivia Lane",
      date: "Nov 30, 2025",
      title: "Finding My Way Back To Calm",
      description:
          "Learning to pause, breathe, and listen to my body changed how I face anxious moments. This is how small steps helped me regain balance...",
      tags: ["Recovery story", "Calm", "Self-help"],
      likes: 200,
      comments: 102,
      category: "User Story",
      avatarUrl: "assets/images/olivia_lane.png",
    ),
    StoryModel(
      name: "Olivia Lane",
      date: "Jan 15, 2024",
      title: "My Journey Through Grief",
      description:
          "After losing my father, I felt lost. Here's how therapy, support groups, and daily walks helped me find peace and strength again...",
      tags: ["Grief journey", "MentalHealth", "Support"],
      likes: 200,
      comments: 102,
      category: "Personal Story",
      avatarUrl: "assets/images/olivia_lane.png",
    ),
    StoryModel(
      name: "Olivia Lane",
      date: "Dec 03, 2024",
      title: "Finding Strength In Solitude",
      description:
          "After a career setback, I embraced alone time. Morning meditations and evening reflections helped me rediscover my inner compass...",
      tags: ["Solitude", "Self-care", "Career"],
      likes: 200,
      comments: 102,
      category: "Biography",
      avatarUrl: "assets/images/olivia_lane.png",
    ),
    StoryModel(
      name: "Olivia Lane",
      date: "Nov 30, 2025",
      title: "Finding My Way Back To Calm",
      description:
          "Learning to pause, breathe, and listen to my body changed how I face anxious moments. This is how small steps helped me regain balance...",
      tags: ["Recovery story", "Calm", "Self-help"],
      likes: 200,
      comments: 102,
      category: "User Story",
      avatarUrl: "assets/images/olivia_lane.png",
    ),
    StoryModel(
      name: "Olivia Lane",
      date: "Nov 30, 2025",
      title: "Finding My Way Back To Calm",
      description:
          "Learning to pause, breathe, and listen to my body changed how I face anxious moments. This is how small steps helped me regain balance...",
      tags: ["Recovery story", "Calm", "Self-help"],
      likes: 200,
      comments: 102,
      category: "User Story",
      avatarUrl: "assets/images/olivia_lane.png",
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/json/recipes.json',
      );
      final data = await json.decode(response);
      if (data is List) {
        recipes.assignAll(data.map((e) => Recipe.fromJson(e)).toList());
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
