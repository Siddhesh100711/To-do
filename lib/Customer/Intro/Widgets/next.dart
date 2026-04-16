import 'package:flutter/material.dart';

class IntroNextButton extends StatelessWidget {
  final VoidCallback onTap;

  const IntroNextButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(60),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFFF8D94B),
          borderRadius: BorderRadius.circular(60),
          boxShadow: const [
            BoxShadow(
              blurRadius: 15,
              offset: Offset(0, 6),
              color: Color(0x33000000),
            ),
          ],
        ),
        child: const Icon(
          Icons.arrow_forward,
          size: 28,
          color: Color(0xFF3A0C0C),
        ),
      ),
    );
  }
}
