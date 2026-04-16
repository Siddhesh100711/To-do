import 'package:flutter/material.dart';

class IntroPageIndicator extends StatelessWidget {
  final int currentIndex;

  const IntroPageIndicator({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildDot(isActive: currentIndex == 0),
        const SizedBox(width: 10),
        _buildDot(isActive: currentIndex == 1),
        const SizedBox(width: 10),
        _buildDot(isActive: currentIndex == 2),
      ],
    );
  }

  Widget _buildDot({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: isActive ? 20 : 10,
      height: 10,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFF8D94B) : const Color(0xFFD8D8D8),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
