class UserModel {
  final String id;
  final String name;
  final String email;
  final String sport;
  final String location;
  final int age;
  final String level;
  final int totalScore;
  final int gamesPlayed;
  final int globalRank;
  final String avatarUrl;
  final List<String> achievements;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.sport,
    required this.location,
    required this.age,
    required this.level,
    required this.totalScore,
    required this.gamesPlayed,
    required this.globalRank,
    this.avatarUrl = '',
    this.achievements = const [],
  });

  // Convert UserModel to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'sport': sport,
      'location': location,
      'age': age,
      'level': level,
      'totalScore': totalScore,
      'gamesPlayed': gamesPlayed,
      'globalRank': globalRank,
      'avatarUrl': avatarUrl,
      'achievements': achievements,
    };
  }

  // Create UserModel from Map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      sport: map['sport'] ?? '',
      location: map['location'] ?? '',
      age: map['age'] ?? 0,
      level: map['level'] ?? '',
      totalScore: map['totalScore'] ?? 0,
      gamesPlayed: map['gamesPlayed'] ?? 0,
      globalRank: map['globalRank'] ?? 0,
      avatarUrl: map['avatarUrl'] ?? '',
      achievements: List<String>.from(map['achievements'] ?? []),
    );
  }

  // Create a copy of UserModel with updated fields
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? sport,
    String? location,
    int? age,
    String? level,
    int? totalScore,
    int? gamesPlayed,
    int? globalRank,
    String? avatarUrl,
    List<String>? achievements,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      sport: sport ?? this.sport,
      location: location ?? this.location,
      age: age ?? this.age,
      level: level ?? this.level,
      totalScore: totalScore ?? this.totalScore,
      gamesPlayed: gamesPlayed ?? this.gamesPlayed,
      globalRank: globalRank ?? this.globalRank,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      achievements: achievements ?? this.achievements,
    );
  }
}