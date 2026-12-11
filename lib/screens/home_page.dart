import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/burger_menu.dart';
import '../widgets/user_profile.dart';
import '../widgets/chat_icon.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(18),

          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.darkBlue, width: 2),
            borderRadius: BorderRadius.circular(18),
          ),

          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                // TOP SECTION
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [BurgerMenu(), UserProfile()],
                ),

                const SizedBox(height: 35),

                // MAIN CONTENT AREA
                Expanded(
                  child: Container(
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: AppColors.pastelBlue,
                      border: Border.all(color: AppColors.darkBlue, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // CHAT SECTION
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [ChatIcon()],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
