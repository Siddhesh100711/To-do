import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/intro_view.dart';
import '../widgets/next.dart';
import '../widgets/indicator.dart';
import '../widgets/get_started.dart';
import '../../../router.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  late final IntroViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = IntroViewModel();
  }

  @override
  void dispose() {
    vm.dispose();
    super.dispose();
  }

  // ✅ FIXED: only navigation here
  void goToLetsYouIn() {
    context.go(AppPaths.letsYouIn);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: vm,
      builder: (context, _) {
        final bool isLastSlide = vm.currentIndex == vm.pages.length - 1;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F8FE),
          body: SafeArea(
            child: Column(
              children: [
                // ✅ Skip Button
                Padding(
                  padding: const EdgeInsets.only(top: 10, right: 20),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: vm.skipToLast,
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          color: Color(0xFF202244),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ✅ PageView
                Expanded(
                  child: PageView.builder(
                    controller: vm.pageController,
                    onPageChanged: vm.onPageChanged,
                    itemCount: vm.pages.length,
                    itemBuilder: (context, index) {
                      final page = vm.pages[index];

                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Text(
                              page.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF202244),
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40),
                            child: Text(
                              page.subtitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF545454),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // ✅ Bottom row (Indicator + Next/Get Started button)
                Padding(
                  padding: const EdgeInsets.only(left: 34, right: 19, bottom: 42),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IntroPageIndicator(currentIndex: vm.currentIndex),

                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          switchInCurve: Curves.easeInOut,
                          switchOutCurve: Curves.easeInOut,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: ScaleTransition(
                                scale: animation,
                                child: child,
                              ),
                            );
                          },
                          child: isLastSlide
                              ? SizedBox(
                            key: const ValueKey("get_started"),
                            width: 220, // ✅ smaller width
                            child: IntroGetStartedButton(
                              onTap: goToLetsYouIn,
                            ),
                          )
                              : SizedBox(
                            key: const ValueKey("next_button"),
                            child: IntroNextButton(
                              onTap: vm.nextPage,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),

              ],
            ),
          ),
        );
      },
    );
  }
}
