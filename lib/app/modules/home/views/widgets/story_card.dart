import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/home_controller.dart';

class StoryCard extends StatelessWidget {
  final StoryModel story;

  const StoryCard({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 22.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0x0A1E1E1E),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: story.avatarUrl.startsWith('assets/')
                    ? AssetImage(story.avatarUrl) as ImageProvider
                    : NetworkImage(story.avatarUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          story.name,
                          style: GoogleFonts.lora(
                            fontSize: 18,
                            height: 1.0,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF1E1E1E),
                          ),
                        ),
                        Container(
                          height: 23,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0x3D778470),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Text(
                            story.category,
                            maxLines: 1,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              height: 1.0,
                              color: const Color(0xFF1E1E1E),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      story.date,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0x991E1E1E),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            story.title,
            style: GoogleFonts.inter(
              fontSize: 16,
              height: 1.0,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1E1E1E),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            story.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF444444),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            story.tags.map((tag) => '#$tag').join(' '),
            style: GoogleFonts.inter(
              fontSize: 13.5,
              color: const Color(0x991E1E1E),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final boxWidth = constraints.maxWidth;
              const dashWidth = 4.0;
              const dashGap = 4.0;
              final dashCount = (boxWidth / (dashWidth + dashGap)).floor();
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(dashCount, (_) {
                  return SizedBox(
                    width: dashWidth,
                    height: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: Color(0xFFD3D3D3)),
                    ),
                  );
                }),
              );
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildActionItem(
                "assets/icons/heart_fill_icon.svg",
                story.likes.toString(),
                iconColor: const Color(0xFFD91A2A),
              ),
              const SizedBox(width: 10),
              _buildActionItem(
                "assets/icons/comment_final.png",
                story.comments.toString(),
                iconColor: const Color(0xFF1E1E1E),
              ),
              const Spacer(),
              const Icon(Icons.more_vert, color: Color(0xFF1E1E1E), size: 24),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem(
    dynamic iconSource,
    String count, {
    Color? iconColor,
  }) {
    return Row(
      children: [
        if (iconSource is String && iconSource.endsWith('.svg'))
          SvgPicture.asset(
            iconSource,
            height: 30,
            width: 30,
            colorFilter: ColorFilter.mode(
              iconColor ?? const Color(0xFF444444),
              BlendMode.srcIn,
            ),
          )
        else if (iconSource is String)
          Image.asset(iconSource, height: 30, width: 30, color: iconColor),
        const SizedBox(width: 5),
        Text(
          count,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF1E1E1E),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
