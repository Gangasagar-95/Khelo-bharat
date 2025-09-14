// // import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/state_manager.dart';
// import 'package:techtitans/Routes/app_routes.dart';

// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final cardColor = const Color(0xFF23272F);
//     final highlightColor = Colors.cyanAccent.shade400;
//     final iconColor = Colors.cyanAccent.shade200;
//     final textColor = Colors.white;
//     final subtitleColor = Colors.grey.shade400;
//     final borderRadius = BorderRadius.circular(20);
//     final fontFamily = 'Roboto';

//     Widget dashboardCard({
//       required String title,
//       required String value,
//       required String change,
//       required IconData icon,
//     }) {
//       return Material(
//         color: cardColor,
//         elevation: 6,
//         borderRadius: borderRadius,
//         child: Container(
//           padding: const EdgeInsets.all(18),
//           decoration: BoxDecoration(borderRadius: borderRadius),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       color: subtitleColor,
//                       fontSize: 14,
//                       fontFamily: fontFamily,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   Icon(icon, color: iconColor, size: 28),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 value,
//                 style: TextStyle(
//                   color: textColor,
//                   fontSize: 32,
//                   fontFamily: fontFamily,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 change,
//                 style: TextStyle(
//                   color: highlightColor,
//                   fontSize: 14,
//                   fontFamily: fontFamily,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     Widget barChart() {
//       final sports = [
//         {'name': 'Track & Field', 'value': 0.8},
//         {'name': 'Football', 'value': 0.6},
//         {'name': 'Basketball', 'value': 0.4},
//         {'name': 'Soccer', 'value': 0.7},
//       ];
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ...sports.map(
//             (sport) => Padding(
//               padding: const EdgeInsets.symmetric(vertical: 10),
//               child: Row(
//                 children: [
//                   SizedBox(
//                     width: 100,
//                     child: Text(
//                       sport['name'] as String,
//                       style: TextStyle(
//                         color: subtitleColor,
//                         fontFamily: fontFamily,
//                         fontSize: 14,
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: Container(
//                       height: 18,
//                       decoration: BoxDecoration(
//                         color: cardColor,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Align(
//                         alignment: Alignment.centerLeft,
//                         child: FractionallySizedBox(
//                           widthFactor: sport['value'] as double,
//                           child: Container(
//                             height: 18,
//                             decoration: BoxDecoration(
//                               color: highlightColor,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       );
//     }

//     Widget quickAction({
//       required IconData icon,
//       required String title,
//       required String subtitle,
//       required VoidCallback onTap,
//     }) {
//       return Material(
//         color: cardColor,
//         elevation: 3,
//         borderRadius: borderRadius,
//         child: InkWell(
//           borderRadius: borderRadius,
//           onTap: onTap,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
//             child: Row(
//               children: [
//                 Icon(icon, color: iconColor, size: 28),
//                 const SizedBox(width: 18),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: TextStyle(
//                           color: textColor,
//                           fontFamily: fontFamily,
//                           fontWeight: FontWeight.w600,
//                           fontSize: 16,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         subtitle,
//                         style: TextStyle(
//                           color: subtitleColor,
//                           fontFamily: fontFamily,
//                           fontSize: 13,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Icon(
//                   Icons.arrow_forward_ios_rounded,
//                   color: Colors.grey,
//                   size: 18,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             final isWide = constraints.maxWidth > 700;
//             return SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Top Section: Dashboard Cards
//                   GridView.count(
//                     crossAxisCount: isWide ? 4 : 2,
//                     shrinkWrap: true, // ✅ important fix
//                     physics:
//                         const NeverScrollableScrollPhysics(), // ✅ fix scroll conflict
//                     mainAxisSpacing: 18,
//                     crossAxisSpacing: 18,
//                     childAspectRatio: 1.2,
//                     children: [
//                       dashboardCard(
//                         title: 'Total Athletes',
//                         value: '1,200',
//                         change: '+5.2%',
//                         icon: Icons.people_alt_rounded,
//                       ),
//                       dashboardCard(
//                         title: 'Top Sport',
//                         value: 'Football',
//                         change: '+2 pts',
//                         icon: Icons.sports_soccer_rounded,
//                       ),
//                       dashboardCard(
//                         title: 'New Signups',
//                         value: '320',
//                         change: '+12%',
//                         icon: Icons.person_add_alt_1_rounded,
//                       ),
//                       dashboardCard(
//                         title: 'Avg Score',
//                         value: '87.4',
//                         change: '+1.1',
//                         icon: Icons.bar_chart_rounded,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 28),
//                   // Middle Section: Chart
//                   Material(
//                     color: cardColor,
//                     elevation: 6,
//                     borderRadius: borderRadius,
//                     child: Padding(
//                       padding: const EdgeInsets.all(20),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Athletes by Sport',
//                             style: TextStyle(
//                               color: textColor,
//                               fontFamily: fontFamily,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 18,
//                             ),
//                           ),
//                           const SizedBox(height: 18),
//                           barChart(),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 28),
//                   // Quick Actions
//                   Text(
//                     'Quick Actions',
//                     style: TextStyle(
//                       color: textColor,
//                       fontFamily: fontFamily,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   Column(
//                     children: [
//                       quickAction(
//                         icon: Icons.leaderboard_rounded,
//                         title: 'View Leaderboard',
//                         subtitle: 'See top performing athletes',
//                         onTap: () {
//                           Navigator.of(context).push(
//                             MaterialPageRoute(
//                               builder: (_) => const LeaderboardScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                       const SizedBox(height: 12),
//                       quickAction(
//                         icon: Icons.groups_rounded,
//                         title: 'Manage Athletes',
//                         subtitle: 'Edit or remove athlete profiles',
//                         onTap: () {
//                           Navigator.of(context).push(
//                             MaterialPageRoute(
//                               builder: (_) => const ManageAthletesScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                       const SizedBox(height: 12),
//                       quickAction(
//                         icon: Icons.star_rounded,
//                         title: 'Shortlisted Athletes',
//                         subtitle: 'View your shortlisted athletes',
//                         onTap: () {
//                           Navigator.of(context).push(
//                             MaterialPageRoute(
//                               builder: (_) => const ShortlistedAthletesScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           color: cardColor,
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(24),
//             topRight: Radius.circular(24),
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.2),
//               blurRadius: 10,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _NavBarItem(
//                   icon: Icons.dashboard_rounded,
//                   label: 'Dashboard',
//                   selected: true,
//                   onTap: () {},
//                 ),
//                 _NavBarItem(
//                   icon: Icons.people_alt_rounded,
//                   label: 'Athletes',
//                   selected: false,
//                   onTap: () {
//                     Get.offNamed(Approutes.athletes);
//                   },
//                 ),
//                 _NavBarItem(
//                   icon: Icons.star_rounded,
//                   label: 'Shortlisted',
//                   selected: false,
//                   onTap: () {},
//                 ),
//                 _NavBarItem(
//                   icon: Icons.settings_rounded,
//                   label: 'Settings',
//                   selected: false,
//                   onTap: () {},
//                 ),
//                 _NavBarItem(
//                   icon: Icons.person_rounded,
//                   label: 'Profile',
//                   selected: false,
//                   onTap: () {},
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _NavBarItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool selected;
//   final VoidCallback onTap;
//   const _NavBarItem({
//     required this.icon,
//     required this.label,
//     required this.selected,
//     required this.onTap,
//   });
//   @override
//   Widget build(BuildContext context) {
//     final color = selected ? Colors.cyanAccent.shade400 : Colors.grey.shade400;
//     return Expanded(
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 6),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(icon, color: color, size: 26),
//               const SizedBox(height: 2),
//               Text(
//                 label,
//                 style: TextStyle(
//                   color: color,
//                   fontWeight: selected ? FontWeight.bold : FontWeight.normal,
//                   fontSize: 12,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Stub screens for navigation
// class LeaderboardScreen extends StatelessWidget {
//   const LeaderboardScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(title: const Text('Leaderboard')),
//       body: const Center(
//         child: Text(
//           'Leaderboard Screen',
//           style: TextStyle(color: Colors.white),
//         ),
//       ),
//     );
//   }
// }

// class ManageAthletesScreen extends StatelessWidget {
//   const ManageAthletesScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(title: const Text('Manage Athletes')),
//       body: const Center(
//         child: Text(
//           'Manage Athletes Screen',
//           style: TextStyle(color: Colors.white),
//         ),
//       ),
//     );
//   }
// }

// class ShortlistedAthletesScreen extends StatelessWidget {
//   const ShortlistedAthletesScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(title: const Text('Shortlisted Athletes')),
//       body: const Center(
//         child: Text(
//           'Shortlisted Athletes Screen',
//           style: TextStyle(color: Colors.white),
//         ),
//       ),
//     );
//   }
// }
