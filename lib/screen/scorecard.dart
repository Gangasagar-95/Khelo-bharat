import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:techtitans/Colors/app_colors.dart';
//import 'package:techtitans/Routes/app_routes.dart';

class PerformanceScorecard extends StatelessWidget {
  const PerformanceScorecard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.primarycolor,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
            //Get.offNamed(Approutes.userhome);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        // leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: Text(
          "Performance Scorecard",
          style: GoogleFonts.poppins(
            color: AppColors.textcolor,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.share, color: Colors.white),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.primarycolor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.greenAccent,
        unselectedItemColor: AppColors.greycolor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: "Leaderboard",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Upload"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Overall Performance Score
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primarycolor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    "Overall Performance Score",
                    style: GoogleFonts.poppins(
                      color: AppColors.textcolor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 100,
                        width: 100,
                        child: CircularProgressIndicator(
                          value: 0.87,
                          strokeWidth: 8,
                          backgroundColor: AppColors.greycolor,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.greenAccent,
                          ),
                        ),
                      ),
                      Text(
                        "87",
                        style: GoogleFonts.poppins(
                          color: AppColors.textcolor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Great performance! You're in the top 15% of athletes.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: AppColors.greycolor,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Strengths
            _buildCategoryCard(
              title: "Strengths",
              icon: Icons.check_circle,
              iconColor: AppColors.greenAccent,
              items: const [
                {"label": "Speed & Acceleration", "score": "95/100"},
                {"label": "Form & Technique", "score": "92/100"},
                {"label": "Consistency", "score": "88/100"},
              ],
              scoreColor: AppColors.greenAccent,
            ),
            const SizedBox(height: 16),

            // Areas for Improvement
            _buildCategoryCard(
              title: "Areas for Improvement",
              icon: Icons.warning,
              iconColor: Colors.amberAccent,
              items: const [
                {"label": "Endurance", "score": "72/100"},
                {"label": "Start Position", "score": "78/100"},
              ],
              scoreColor: Colors.amberAccent,
            ),
            const SizedBox(height: 16),

            // AI Suggestions
            _buildCategoryCard(
              title: "AI Suggestions",
              icon: Icons.lightbulb,
              iconColor: Colors.cyanAccent,
              items: const [
                {"label": "Improve Stamina & Steps", "score": ""},
                {"label": "Work on explosive start", "score": ""},
              ],
              scoreColor: Colors.cyanAccent,
              showScores: false,
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Card Widget
  static Widget _buildCategoryCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Map<String, String>> items,
    required Color scoreColor,
    bool showScores = true,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primarycolor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 6),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: AppColors.textcolor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item["label"]!,
                    style: GoogleFonts.poppins(
                      color: AppColors.textcolor,
                      fontSize: 14,
                    ),
                  ),
                  if (showScores)
                    Text(
                      item["score"]!,
                      style: GoogleFonts.poppins(
                        color: scoreColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
