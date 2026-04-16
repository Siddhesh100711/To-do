import 'package:flutter/material.dart';
import 'intro_page.dart';

class IntroViewModel extends ChangeNotifier {
  final PageController pageController = PageController();

  final List<IntroPageModel> pages = const [
    IntroPageModel(
      title: "CRM App to Manage Business",
      subtitle: "We Provide Classes Online Classes and Pre Recorded Lectures.!",
    ),
    IntroPageModel(
      title: "Monitor All Departments",
      subtitle: "Book or Save the lecture for the future.",
    ),
    IntroPageModel(
      title: "Manage All the Clients",
      subtitle: "Analyse your scores and track your results.",
    ),
  ];

  int currentIndex = 0;

  void onPageChanged(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void nextPage() {
    if (currentIndex < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipToLast() {
    pageController.animateToPage(
      pages.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
