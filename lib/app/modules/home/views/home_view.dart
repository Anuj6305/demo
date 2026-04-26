import 'package:demo/app/modules/home/views/widgets/app_bar_widget.dart';
import 'package:demo/app/modules/home/views/widgets/recipe_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import 'widgets/story_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return PageView(children: [buildRecipesPage(), buildMyStorePage()]);
  }

  Widget buildRecipesPage() {
    return Scaffold(
      appBar: const AppBarWidget(title: "My Recipes"),
      body: Obx(
        () => ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          itemCount: controller.recipes.length,
          itemBuilder: (context, index) {
            return RecipeCard(recipe: controller.recipes[index]);
          },
        ),
      ),
    );
  }

  Widget buildMyStorePage() {
    return Scaffold(
      appBar: AppBarWidget(title: "My Stories"),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 24, bottom: 80),
        itemCount: controller.stories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: StoryCard(story: controller.stories[index]),
          );
        },
      ),
    );
  }
}
