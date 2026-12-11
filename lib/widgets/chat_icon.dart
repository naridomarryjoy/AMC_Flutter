import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class ChatIcon extends StatefulWidget {
  const ChatIcon({super.key});

  @override
  State<ChatIcon> createState() => _ChatIconState();
}

class _ChatIconState extends State<ChatIcon> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => isHovered = true);
      },
      onExit: (_) {
        setState(() => isHovered = false);
      },
      child: AnimatedScale(
        scale: isHovered ? 1.15 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            color: isHovered ? AppColors.lightBlue : AppColors.darkBlue,
            shape: BoxShape.circle,
            boxShadow: isHovered
                ? [
                    BoxShadow(
                      color: AppColors.darkBlue.withOpacity(0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : [],
          ),
          child: Icon(
            Icons.chat_bubble_outline,
            color: isHovered ? AppColors.darkBlue : AppColors.white,
            size: 27,
          ),
        ),
      ),
    );
  }
}
