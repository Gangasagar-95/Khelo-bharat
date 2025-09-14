import 'package:flutter/material.dart';

class AthleteRankingScreen extends StatefulWidget {
  const AthleteRankingScreen({super.key});

  @override
  State<AthleteRankingScreen> createState() => _AthleteRankingScreenState();
}

class _AthleteRankingScreenState extends State<AthleteRankingScreen> {
  Widget athleteCard(String name, String sport, int age, String location, int score, String imageUrl) {
    return Card(
      color: Colors.black26,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(imageUrl),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$sport • $age • $location"),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(score.toString(), style: const TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text("View Profile", style: TextStyle(color: Colors.cyan, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("Top Performers", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        athleteCard("Marcus Thompson", "Track & Field", 23, "California, USA", 98,
            "https://randomuser.me/api/portraits/men/32.jpg"),
        athleteCard("Sarah Johnson", "Track & Field", 21, "Toronto, Canada", 94,
            "https://randomuser.me/api/portraits/women/44.jpg"),
        athleteCard("David Kim", "Track & Field", 25, "Seoul, South Korea", 91,
            "https://randomuser.me/api/portraits/men/54.jpg"),
      ],
    );
  }
}