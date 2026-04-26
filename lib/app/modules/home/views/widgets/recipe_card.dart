import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../controllers/home_controller.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 25,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 140,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      bottomLeft: Radius.circular(14),
                    ),
                    child: Image.asset(recipe.image, fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: SvgPicture.asset("assets/icons/bookmark_icon.svg"),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          recipe.title,
                          style: GoogleFonts.lora(
                            fontSize: 16,
                            height: 1.0,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF1E1E1E),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.more_vert,
                              color: Colors.black,
                              size: 24,
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      'Shared by ${recipe.sharedBy}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xff1E1E1E).withAlpha(150),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem(
                            "assets/icons/clock_icon.svg",
                            recipe.time,
                          ),
                        ),
                        Expanded(
                          child: _buildInfoItem(
                            "assets/icons/dine_icon.svg",
                            recipe.category,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem(
                            "assets/icons/heart_icon.svg",
                            recipe.likes.toString(),
                          ),
                        ),
                        Expanded(
                          child: _buildInfoItem(
                            "assets/icons/comment_icon.svg",
                            recipe.comments.toString(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String icon, String text) {
    return Row(
      children: [
        SvgPicture.asset(icon, height: 25, width: 20),
        SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 13, color: Color(0xff1E1E1E))),
      ],
    );
  }
}
