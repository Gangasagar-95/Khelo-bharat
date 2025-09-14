import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:techtitans/Colors/app_colors.dart';


class TrainingTips extends StatelessWidget {
  const TrainingTips({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.primarycolor,
        elevation: 0,
        leading:  IconButton(
          onPressed: () {
            Get.back();
            //Get.offNamed(Approutes.userhome);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "Training Tips",
          style: GoogleFonts.poppins(
            color: AppColors.textcolor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.primarycolor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.greenAccent,
        unselectedItemColor: AppColors.greycolor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.leaderboard), label: "Leaderboard"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Upload"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter Chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildFilterChip("All", true),
                  _buildFilterChip("Speed", false),
                  _buildFilterChip("Endurance", false),
                  _buildFilterChip("Technique", false),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Training List
            Expanded(
              child: ListView(
                children: [
                  _buildTrainingCard(
                    image: "https://picsum.photos/400/200?1",
                    title: "Sprint Drill - 100m Intervals",
                    description:
                        "3x100m runs with 2-minute rest between sets. Focus on explosive starts and maintaining form.",
                    duration: "20 mins",
                    intensity: "High Intensity",
                  ),
                  const SizedBox(height: 12),
                  _buildTrainingCard(
                    image: "https://picsum.photos/400/200?2",
                    title: "Tempo Run Training",
                    description:
                        "20-minute sustained run at comfortably hard pace. Improves lactate threshold.",
                    duration: "25 mins",
                    intensity: "Moderate",
                  ),
                  const SizedBox(height: 12),
                  _buildTrainingCard(
                    image: "https://picsum.photos/400/200?3",
                    title: "Strength Core Workout",
                    description:
                        "Plank holds, crunches, and rotational exercises to strengthen core stability.",
                    duration: "15 mins",
                    intensity: "Medium",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Filter chip widget
  static Widget _buildFilterChip(String label, bool selected) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(
          label,
          style: GoogleFonts.poppins(
            color: selected ? Colors.black : AppColors.textcolor,
            fontWeight: FontWeight.w500,
          ),
        ),
        selected: selected,
        selectedColor: AppColors.greenAccent,
        backgroundColor: AppColors.primarycolor,
        onSelected: (_) {},
      ),
    );
  }

  // Training Card widget
  static Widget _buildTrainingCard({
    required String image,
    required String title,
    required String description,
    required String duration,
    required String intensity,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primarycolor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              image,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: AppColors.textcolor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    color: AppColors.greycolor,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time,
                        size: 16, color: AppColors.greycolor),
                    const SizedBox(width: 4),
                    Text(
                      duration,
                      style: GoogleFonts.poppins(
                        color: AppColors.greycolor,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.fitness_center,
                        size: 16, color: AppColors.greycolor),
                    const SizedBox(width: 4),
                    Text(
                      intensity,
                      style: GoogleFonts.poppins(
                        color: AppColors.greycolor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

