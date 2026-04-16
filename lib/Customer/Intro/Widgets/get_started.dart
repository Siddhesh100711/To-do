import 'package:flutter/material.dart';

class IntroGetStartedButton extends StatelessWidget {
  final VoidCallback onTap;

  const IntroGetStartedButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        height: 54, // ✅ smaller (was 60)
        padding: const EdgeInsets.symmetric(horizontal: 16), // ✅ smaller
        decoration: BoxDecoration(
          color: const Color(0xFFF8D94B),
          borderRadius: BorderRadius.circular(100),
          boxShadow: const [
            BoxShadow(
              blurRadius: 12, // ✅ slightly less
              offset: Offset(0, 5),
              color: Color(0x33000000),
            ),
          ],
        ),
        child: Row(
          children: [
            const Expanded(
              child: Center(
                child: Text(
                  "Get Started",
                  style: TextStyle(
                    color: Color(0xFF3A0C0C),
                    fontSize: 16, // ✅ smaller
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // ✅ Right maroon circle arrow
            Container(
              width: 42, // ✅ smaller (was 46)
              height: 42,
              decoration: const BoxDecoration(
                color: Color(0xFF3A0C0C),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward,
                color: Color(0xFFF8D94B),
                size: 20, // ✅ smaller
              ),
            ),
          ],
        ),
      ),
    );
  }
}
