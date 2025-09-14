import 'package:flutter/material.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  // Color constants
  static const Color backgroundColor = Color(0xFF0D0D0D);
  static const Color cardColor = Color(0xFF1A1A1A);
  static const Color lightCardColor = Color(0xFF2A2A2A);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color accentCyan = Color(0xFF00E5FF);
  //static const Color accentGreen = Color(0xFFB2FF59);

  // Dropdown state
  String selectedSport = "All Sports";
  String selectedRegion = "Global";

  // Available sports
  final List<String> sports = [
    "All Sports",
    "Track & Field",
    "Swimming",
    "Gymnastics",
    "Basketball",
    "Football",
    "Tennis",
    "Volleyball",
    "Badminton",
    "Cricket",
    "Hockey",
    "Athletics",
  ];

  // Available regions
  final List<String> regions = [
    "Global",
    "North America",
    "Europe",
    "Asia",
    "South America",
    "Africa",
    "Oceania",
  ];

  // Sample data
  final List<Map<String, dynamic>> allPlayers = [
    {
      "rank": 4,
      "name": "Emma Rodriguez",
      "sport": "Track & Field",
      "location": "Madrid, Spain",
      "points": 89,
      "isCurrentUser": false,
    },
    {
      "rank": 15,
      "name": "Alex Johnson",
      "sport": "Track & Field",
      "location": "California, USA",
      "points": 87,
      "isCurrentUser": true,
    },
    {
      "rank": 22,
      "name": "Michael Chen",
      "sport": "Swimming",
      "location": "Tokyo, Japan",
      "points": 84,
      "isCurrentUser": false,
    },
    {
      "rank": 28,
      "name": "Sophie Williams",
      "sport": "Gymnastics",
      "location": "London, UK",
      "points": 82,
      "isCurrentUser": false,
    },
    {
      "rank": 31,
      "name": "Carlos Mendez",
      "sport": "Track & Field",
      "location": "Barcelona, Spain",
      "points": 80,
      "isCurrentUser": false,
    },
    {
      "rank": 35,
      "name": "James Wilson",
      "sport": "Basketball",
      "location": "New York, USA",
      "points": 78,
      "isCurrentUser": false,
    },
    {
      "rank": 42,
      "name": "Maria Garcia",
      "sport": "Tennis",
      "location": "Buenos Aires, Argentina",
      "points": 75,
      "isCurrentUser": false,
    },
    {
      "rank": 48,
      "name": "Ahmed Hassan",
      "sport": "Football",
      "location": "Cairo, Egypt",
      "points": 72,
      "isCurrentUser": false,
    },
  ];

  // Get filtered players based on selected sport and region
  List<Map<String, dynamic>> get filteredPlayers {
    return allPlayers.where((player) {
      bool sportMatch =
          selectedSport == "All Sports" || player["sport"] == selectedSport;
      bool regionMatch =
          selectedRegion == "Global" ||
          _isPlayerInRegion(player["location"], selectedRegion);
      return sportMatch && regionMatch;
    }).toList();
  }

  // Helper method to check if player is in selected region
  bool _isPlayerInRegion(String location, String region) {
    switch (region) {
      case "North America":
        return location.contains("USA") ||
            location.contains("Canada") ||
            location.contains("Mexico");
      case "Europe":
        return location.contains("Spain") ||
            location.contains("UK") ||
            location.contains("France") ||
            location.contains("Germany") ||
            location.contains("Italy") ||
            location.contains("Netherlands");
      case "Asia":
        return location.contains("Japan") ||
            location.contains("China") ||
            location.contains("India") ||
            location.contains("South Korea") ||
            location.contains("Thailand");
      case "South America":
        return location.contains("Argentina") ||
            location.contains("Brazil") ||
            location.contains("Chile");
      case "Africa":
        return location.contains("Egypt") ||
            location.contains("South Africa") ||
            location.contains("Nigeria");
      case "Oceania":
        return location.contains("Australia") ||
            location.contains("New Zealand");
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter and Sorting Section
            _buildFilterSection(),
            const SizedBox(height: 12),

            // Filter indicators
            if (selectedSport != "All Sports" || selectedRegion != "Global")
              _buildFilterIndicators(),

            const SizedBox(height: 20),

            // Top Performers Card
            _buildTopPerformersCard(),
            const SizedBox(height: 16),

            // Player List
            _buildPlayerList(),
            const SizedBox(height: 100), // Space for bottom navigation
          ],
        ),
      ),
    //  bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      title: Row(
        children: [
          const Text(
            "Leaderboard",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: accentCyan,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(
              Icons.emoji_events,
              color: backgroundColor,
              size: 20,
            ),
          ),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.filter_list, color: textPrimary, size: 24),
        ),
      ],
    );
  }

  Widget _buildFilterSection() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2A2A2A)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedSport,
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: textSecondary,
                  size: 20,
                ),
                style: const TextStyle(
                  color: textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                dropdownColor: cardColor,
                items: sports.map((String sport) {
                  return DropdownMenuItem<String>(
                    value: sport,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        sport,
                        style: const TextStyle(
                          color: textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedSport = newValue;
                    });
                  }
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2A2A2A)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedRegion,
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: textSecondary,
                  size: 20,
                ),
                style: const TextStyle(
                  color: textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                dropdownColor: cardColor,
                items: regions.map((String region) {
                  return DropdownMenuItem<String>(
                    value: region,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        region,
                        style: const TextStyle(
                          color: textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedRegion = newValue;
                    });
                  }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterIndicators() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (selectedSport != "All Sports")
          _buildFilterChip(
            label: selectedSport,
            onRemove: () {
              setState(() {
                selectedSport = "All Sports";
              });
            },
          ),
        if (selectedRegion != "Global")
          _buildFilterChip(
            label: selectedRegion,
            onRemove: () {
              setState(() {
                selectedRegion = "Global";
              });
            },
          ),
      ],
    );
  }

  Widget _buildFilterChip({
    required String label,
    required VoidCallback onRemove,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: accentCyan.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentCyan.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: accentCyan,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: Icon(Icons.close, size: 16, color: accentCyan),
          ),
        ],
      ),
    );
  }

  Widget _buildTopPerformersCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Top Performers",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildTopPerformer(
                name: "Sarah",
                points: "94",
                rank: 2,
                avatarColor: Colors.grey,
                height: 60,
              ),
              _buildTopPerformer(
                name: "Marcus T.",
                points: "98",
                rank: 1,
                avatarColor: accentCyan,
                height: 80,
                isFirst: true,
              ),
              _buildTopPerformer(
                name: "David K.",
                points: "91",
                rank: 3,
                avatarColor: Colors.orange,
                height: 60,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopPerformer({
    required String name,
    required String points,
    required int rank,
    required Color avatarColor,
    required double height,
    bool isFirst = false,
  }) {
    return Column(
      children: [
        // Avatar with glow effect for first place
        Container(
          decoration: isFirst
              ? BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: accentCyan.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                )
              : null,
          child: CircleAvatar(
            radius: isFirst ? 35 : 30,
            backgroundColor: avatarColor,
            child: Text(
              name[0],
              style: TextStyle(
                color: backgroundColor,
                fontSize: isFirst ? 20 : 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Points bar
        Container(
          height: height,
          width: 24,
          decoration: BoxDecoration(
            color: avatarColor,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(height: 12),
        // Name and points
        Text(
          name,
          style: const TextStyle(
            color: textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          "$points pts",
          style: const TextStyle(
            color: textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "All Players",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textPrimary,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: accentCyan.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: accentCyan.withOpacity(0.3)),
              ),
              child: Text(
                "${filteredPlayers.length} players",
                style: const TextStyle(
                  fontSize: 12,
                  color: accentCyan,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        filteredPlayers.isEmpty
            ? _buildNoPlayersFound()
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredPlayers.length,
                itemBuilder: (context, index) {
                  final player = filteredPlayers[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: player['isCurrentUser']
                          ? lightCardColor
                          : cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: player['isCurrentUser']
                          ? Border.all(color: accentCyan.withOpacity(0.3))
                          : null,
                    ),
                    child: Row(
                      children: [
                        // Rank
                        Container(
                          width: 40,
                          child: Text(
                            "#${player['rank']}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: player['isCurrentUser']
                                  ? accentCyan
                                  : textSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Avatar
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: accentCyan,
                          child: Text(
                            player['name'][0],
                            style: const TextStyle(
                              color: backgroundColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Name and details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    player['name'],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: textPrimary,
                                    ),
                                  ),
                                  if (player['isCurrentUser']) ...[
                                    const SizedBox(width: 4),
                                    Text(
                                      "(You)",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: accentCyan,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                "${player['sport']} • ${player['location']}",
                                style: const TextStyle(
                                  color: textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Points
                        Text(
                          "${player['points']} pts",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ],
    );
  }

  Widget _buildNoPlayersFound() {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: textSecondary.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            "No players found",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Try adjusting your filters",
            style: TextStyle(
              fontSize: 14,
              color: textSecondary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: cardColor,
        border: Border(top: BorderSide(color: Color(0xFF2A2A2A), width: 1)),
      ),
      child: BottomNavigationBar(
        currentIndex: 1, // Leaderboard is selected
        onTap: (index) {
          // Navigation logic would go here
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: cardColor,
        selectedItemColor: accentCyan,
        unselectedItemColor: textSecondary,
        selectedLabelStyle: const TextStyle(fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: 'Leaderboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Upload'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}