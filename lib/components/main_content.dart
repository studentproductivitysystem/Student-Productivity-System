import 'package:flutter/material.dart';

class MainContent extends StatelessWidget {
  final List<Widget> screens;
  final PageController pageController;

  const MainContent({
    Key? key,
    required this.screens,
    required this.pageController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("Is PageController attached? ${pageController.hasClients}");
    return PageView.builder(
      controller: pageController,
      itemCount: screens.length,
      itemBuilder: (context, index) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: screens[index],
        );
      },
    );
  }
} 