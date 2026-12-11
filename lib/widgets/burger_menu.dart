import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class BurgerMenu extends StatefulWidget {
  const BurgerMenu({super.key});

  @override
  State<BurgerMenu> createState() => _BurgerMenuState();
}

class _BurgerMenuState extends State<BurgerMenu> {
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
        scale: isHovered ? 1.10 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            color: isHovered ? AppColors.darkBlue : AppColors.lightBlue,
            borderRadius: BorderRadius.circular(isHovered ? 18 : 12),
            boxShadow: isHovered
                ? [
                    BoxShadow(
                      color: AppColors.darkBlue.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : [],
          ),
          child: Icon(
            Icons.menu,
            color: isHovered ? AppColors.white : AppColors.darkBlue,
            size: 32,
          ),
        ),
      ),
    );
  }
}
