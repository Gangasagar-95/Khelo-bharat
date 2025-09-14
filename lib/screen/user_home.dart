
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart'; // 👈 required for navigation
import 'package:techtitans/Colors/app_colors.dart';
import 'package:techtitans/Routes/app_routes.dart';

class UserHome extends StatelessWidget {
  const UserHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,

      // ✅ Bottom nav with IconButtons
      // bottomNavigationBar: Container(
      //   color: AppColors.primarycolor,
      //   padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       IconButton(
      //         onPressed: () => Get.toNamed(Approutes.userhome),
      //         icon: Icon(Icons.home, color: AppColors.greenAccent),
      //       ),
      //       IconButton(
      //         onPressed: () => Get.toNamed(Approutes.leaderboard),
      //         icon: Icon(Icons.leaderboard, color: AppColors.greycolor),
      //       ),
      //       IconButton(
      //         onPressed: () => Get.toNamed(Approutes.uploadperformance),
      //         icon: Icon(Icons.add, color: AppColors.greycolor),
      //       ),
      //       IconButton(
      //         onPressed: () => Get.toNamed(Approutes.userprofile),
      //         icon: Icon(Icons.person, color: AppColors.greycolor),
      //       ),
      //     ],
      //   ),
      // ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome text
                Text(
                  "Welcome back, Alex! 👋",
                  style: GoogleFonts.poppins(
                    color: AppColors.textcolor,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Ready to showcase your talent?",
                  style: GoogleFonts.poppins(
                    color: AppColors.greycolor,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 20),

                // Upload Performance card
                _uploadPerformanceCard(),

                const SizedBox(height: 12),

                // ✅ Direct ElevatedButtons with Get.toNamed()
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primarycolor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.topLeft,
                      ),
                      onPressed: () => Get.toNamed(Approutes.scorecard),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.article, color: AppColors.textcolor, size: 28),
                          const SizedBox(height: 10),
                          Text(
                            "My Scorecard",
                            style: GoogleFonts.poppins(
                              color: AppColors.textcolor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: Text(
                              "View your latest scores",
                              style: GoogleFonts.poppins(
                                color: AppColors.greycolor,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primarycolor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.topLeft,
                      ),
                      onPressed: () => Get.toNamed(Approutes.leaderboard),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.emoji_events, color: AppColors.textcolor, size: 28),
                          const SizedBox(height: 10),
                          Text(
                            "Leaderboard",
                            style: GoogleFonts.poppins(
                              color: AppColors.textcolor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: Text(
                              "See top athletes",
                              style: GoogleFonts.poppins(
                                color: AppColors.greycolor,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primarycolor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.topLeft,
                      ),
                      onPressed: () => Get.toNamed(Approutes.trainingtips),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.tips_and_updates, color: AppColors.textcolor, size: 28),
                          const SizedBox(height: 10),
                          Text(
                            "Training Tips",
                            style: GoogleFonts.poppins(
                              color: AppColors.textcolor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: Text(
                              "Improve your skills",
                              style: GoogleFonts.poppins(
                                color: AppColors.greycolor,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primarycolor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.topLeft,
                      ),
                      onPressed: () => Get.toNamed(Approutes.userprofile),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.person, color: AppColors.textcolor, size: 28),
                          const SizedBox(height: 10),
                          Text(
                            "My Profile",
                            style: GoogleFonts.poppins(
                              color: AppColors.textcolor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: Text(
                              "View achievements",
                              style: GoogleFonts.poppins(
                                color: AppColors.greycolor,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Recent Activity
                Text(
                  "Recent Activity",
                  style: GoogleFonts.poppins(
                    color: AppColors.textcolor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),

                _activityCard(Icons.videocam, "Sprint Analysis Completed",
                    "Score: 87/100 • 2 hours ago"),
                const SizedBox(height: 10),
                _activityCard(Icons.trending_up, "Moved up in rankings",
                    "Now #15 in Track & Field • Yesterday"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Upload Performance Card
  Widget _uploadPerformanceCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primarycolor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left side
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.upload_file, color: AppColors.textcolor, size: 32),
              const SizedBox(height: 8),
              Text(
                "Upload\nPerformance",
                style: GoogleFonts.poppins(
                  color: AppColors.textcolor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Record or upload\nyour best moments",
                style: GoogleFonts.poppins(
                  color: AppColors.greycolor,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const Spacer(),

          // Right side: Upload button
          ElevatedButton(
            onPressed: () {
              Get.toNamed(Approutes.uploadperformance);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text("Upload"),
          ),
        ],
      ),
    );
  }

  /// Activity Card
  Widget _activityCard(IconData icon, String title, String subtitle) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primarycolor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.greenAccent, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: AppColors.textcolor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    color: AppColors.greycolor,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
