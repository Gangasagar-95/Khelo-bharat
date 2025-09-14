import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techtitans/Routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // State variables
  String? selectedUserType;
  String? selectedRole;
  final TextEditingController _organizationController = TextEditingController();

  // Color constants matching the image
  static const Color backgroundColor = Color(0xFF0D0D0D);
  static const Color cardColor = Color(0xFF1A1A1A);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color accentCyan = Color(0xFF00E5FF);
  static const Color buttonColor = Color(0xFF2A2A2A);
  static const Color selectedButtonColor = Color(0xFF3A3A3A);
  static const Color borderColor = Color(0xFF404040);

  // Role options
  final List<String> roleOptions = ["Coach", "Recruiter", "Scout"];

  @override
  void dispose() {
    _organizationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: isSmallScreen ? 20 : 40,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: isSmallScreen ? 20 : 40),

              // Title
              Text(
                "Welcome to TalentScout",
                style: TextStyle(
                  fontSize: isSmallScreen ? 24 : 28,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // Subtitle
              Text(
                "Join thousands of athletes worldwide",
                style: TextStyle(
                  fontSize: isSmallScreen ? 14 : 16,
                  color: textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isSmallScreen ? 30 : 40),

              // I am a section
              Text(
                "I am a:",
                style: TextStyle(
                  fontSize: isSmallScreen ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              // User type buttons
              Row(
                children: [
                  Expanded(
                    child: _buildUserTypeButton(
                      "Athlete",
                      selectedUserType == "Athlete",
                      () => setState(() => selectedUserType = "Athlete"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildUserTypeButton(
                      "Judge/Admin",
                      selectedUserType == "Judge/Admin",
                      () => setState(() => selectedUserType = "Judge/Admin"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isSmallScreen ? 30 : 40),

              // Continue with buttons
              _buildContinueButton(
                "Continue with Google",
                Icons.g_mobiledata,
                () => _showComingSoonDialog("Google"),
              ),
              const SizedBox(height: 12),

              _buildContinueButton(
                "Continue with Phone",
                Icons.phone,
                () => _showComingSoonDialog("Phone"),
              ),
              const SizedBox(height: 12),

              _buildContinueButton(
                "Continue with Email",
                Icons.email,
                () => _showComingSoonDialog("Email"),
              ),
              SizedBox(height: isSmallScreen ? 30 : 40),

              // Organization field
              _buildTextField(
                controller: _organizationController,
                label: "Organization",
                hint: "Enter your organization",
                icon: Icons.business,
              ),
              const SizedBox(height: 16),

              // Role dropdown
              _buildRoleDropdown(),
              SizedBox(height: isSmallScreen ? 30 : 40),

              // Continue button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _handleContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentCyan,
                    foregroundColor: backgroundColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: isSmallScreen ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: isSmallScreen ? 20 : 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserTypeButton(
    String text,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: isSelected ? selectedButtonColor : buttonColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? accentCyan : borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isSelected ? accentCyan : textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton(
    String text,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: textPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          style: const TextStyle(color: textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: textSecondary),
            prefixIcon: Icon(icon, color: accentCyan),
            filled: true,
            fillColor: cardColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: accentCyan),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Role",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedRole,
              hint: const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Text(
                  "Select role",
                  style: TextStyle(color: textSecondary),
                ),
              ),
              icon: const Padding(
                padding: EdgeInsets.only(right: 16),
                child: Icon(Icons.arrow_drop_down, color: accentCyan),
              ),
              style: const TextStyle(color: textPrimary),
              dropdownColor: cardColor,
              items: roleOptions.map((String role) {
                return DropdownMenuItem<String>(
                  value: role,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Text(role),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedRole = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  void _showComingSoonDialog(String feature) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            "Coming Soon",
            style: TextStyle(color: textPrimary, fontWeight: FontWeight.bold),
          ),
          content: Text(
            "$feature sign-up feature will be available soon!",
            style: const TextStyle(color: textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "OK",
                style: TextStyle(
                  color: accentCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _handleContinue() {
    if (selectedUserType == "Athlete") {
      Get.toNamed(Approutes.athlete_login);
    }
    if (selectedUserType == "Judge/Admin") {
      Get.toNamed(Approutes.adminscreen);
    }
    if (selectedUserType == "null") {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: cardColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            title: Text(
              "Missing Information",
              style: TextStyle(color: textPrimary, fontWeight: FontWeight.bold),
            ),
          );
        },
      );
    }
  }
}

//   void _handleContinue() {
//     // Check if all fields are filled
//     if (selectedUserType == "Athlete" ||
//         _organizationController.text.trim().isEmpty ||
//         selectedRole == null) {
//       showDialog(
//         context: context,
//         builder: (BuildContext context) {
//           return AlertDialog(
//             backgroundColor: cardColor,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             title: Text(
//               "Missing Information",
//               style: TextStyle(color: textPrimary, fontWeight: FontWeight.bold),
//             ),
//             content: const Text(
//               "Please fill out all fields to continue.",
//               style: TextStyle(color: textSecondary),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.of(context).pop(),
//                 child: Text(
//                   "OK",
//                   style: TextStyle(
//                     color: accentCyan,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       );
//       return;
//     }

//     // All fields are filled - show success message
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: cardColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           title: Text(
//             "Success!",
//             style: TextStyle(color: textPrimary, fontWeight: FontWeight.bold),
//           ),
//           content: Text(
//             "Welcome to TalentScout!\n\nUser Type: $selectedUserType\nOrganization: ${_organizationController.text}\nRole: $selectedRole",
//             style: const TextStyle(color: textSecondary),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: Text(
//                 "Continue",
//                 style: TextStyle(
//                   color: accentCyan,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
