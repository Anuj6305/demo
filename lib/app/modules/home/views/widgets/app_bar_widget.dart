import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppBarWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 90,
      surfaceTintColor: Colors.white,
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: 22,
          color: Colors.black,
        ),
      ),
      centerTitle: false,
      titleSpacing: 10,
      leading: Center(
        child: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            'assets/icons/back_arrow.svg',
            height: 40,
            width: 40,
          ),
        ),
      ),
      leadingWidth: 65,
      backgroundColor: Colors.white,
      actions: [
        Center(
          child: SvgPicture.asset(
            "assets/icons/search_icon.svg",
            height: 40,
            width: 40,
          ),
        ),
        const SizedBox(width: 20),
      ],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      shadowColor: Colors.black.withOpacity(0.25),
      elevation: 2,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90.0);
}
