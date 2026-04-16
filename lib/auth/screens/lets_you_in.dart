import 'package:flutter/material.dart';

class LetsYouInScreen extends StatelessWidget {
  const LetsYouInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FE),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 140),

              const Text(
                "Let’s you in",
                style: TextStyle(
                  color: Color(0xFF202244),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

              // ✅ Google Button
              _SocialButton(
                icon: _SocialIcon.google,
                text: "Continue with Google",
                onTap: () {},
              ),

              const SizedBox(height: 18),

              // ✅ Apple Button
              _SocialButton(
                icon: _SocialIcon.apple,
                text: "Continue with Apple",
                onTap: () {},
              ),

              const SizedBox(height: 18),

              // ✅ Facebook (In your screenshot it shows Google again, but better add FB)
              _SocialButton(
                icon: _SocialIcon.facebook,
                text: "Continue with Facebook",
                onTap: () {},
              ),

              const SizedBox(height: 30),

              const Text(
                "( Or )",
                style: TextStyle(
                  color: Color(0xFF545454),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // ✅ Yellow Sign In Button
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Sign In pressed ✅")),
                  );
                },
                borderRadius: BorderRadius.circular(100),
                child: Container(
                  height: 60,
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8D94B),
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 15,
                        offset: Offset(0, 6),
                        color: Color(0x33000000),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Sign In with Your Account",
                            style: TextStyle(
                              color: Color(0xFF3A0C0C),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 46,
                        height: 46,
                        decoration: const BoxDecoration(
                          color: Color(0xFF3A0C0C),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Color(0xFFF8D94B),
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don’t have an Account? ",
                    style: TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Go to Sign Up ✅")),
                      );
                    },
                    child: const Text(
                      "SIGN UP",
                      style: TextStyle(
                        color: Color(0xFF246BFD),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        decorationThickness: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _SocialIcon { google, apple, facebook }

class _SocialButton extends StatelessWidget {
  final _SocialIcon icon;
  final String text;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        height: 60,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(100),
          boxShadow: const [
            BoxShadow(
              blurRadius: 10,
              offset: Offset(0, 4),
              color: Color(0x22000000),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(child: _buildIcon()),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Color(0xFF545454),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    switch (icon) {
      case _SocialIcon.google:
        return const Icon(Icons.g_mobiledata, size: 32, color: Colors.red);
      case _SocialIcon.apple:
        return const Icon(Icons.apple, size: 26, color: Colors.black);
      case _SocialIcon.facebook:
        return const Icon(Icons.facebook, size: 24, color: Colors.blue);
    }
  }
}
