import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> slides = [
    {
      "image": "asset/images/slide1.png",
      "title": "Millions of athletes go unnoticed.",
      "desc":
          "Talented athletes worldwide lack the platform to showcase their skills to scouts and coaches."
    },
    {
      "image": "asset/images/slide2.png",
      "title": "Upload. Get scored. Get noticed.",
      "desc":
          "Share your performance, receive AI scores, and get discovered by talent scouts."
    },
    {
      "image": "asset/images/slide3.png",
      "title": "Track your progress.",
      "desc":
          "Monitor your growth with performance analytics and insights powered by AI."
    },
    {
      "image": "asset/images/slide4.png",
      "title": "Your journey starts here!",
      "desc":
          "Join the platform, build your profile, and take the first step toward your sports career.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: slides.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 80,
                        backgroundImage: AssetImage(slides[index]["image"]!),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        slides[index]["title"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.cyanAccent,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          slides[index]["desc"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                slides.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentIndex == index
                        ? Colors.cyanAccent
                        : Colors.grey,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Next / Get Started button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyanAccent,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (_currentIndex < slides.length - 1) {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  } else {
                    // TODO: Navigate to Home/Dashboard screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("✅ Get Started Clicked!")),
                    );
                  }
                },
                child: Text(
                  _currentIndex == slides.length - 1
                      ? "Get Started"
                      : "Next",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}