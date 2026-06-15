import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';

class MainLayout extends StatelessWidget {
  final String title;
  final Widget child;

  const MainLayout({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Row(
        children: [

          const Sidebar(),

          Expanded(
            child: Column(
              children: [

                TopBar(title: title),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}