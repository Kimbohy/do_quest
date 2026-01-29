import 'package:flutter/material.dart';

enum QuestDifficulty {
  easy(
    exp: 10,
    gold: 5,
    color: Color(0xFF4CAF50),
    label: 'Easy',
  ),
  medium(
    exp: 25,
    gold: 15,
    color: Color(0xFFFFA726),
    label: 'Medium',
  ),
  hard(
    exp: 50,
    gold: 30,
    color: Color(0xFFE53935),
    label: 'Hard',
  ),
  legendary(
    exp: 100,
    gold: 75,
    color: Color(0xFF9C27B0),
    label: 'Legendary',
  );

  const QuestDifficulty({
    required this.exp,
    required this.gold,
    required this.color,
    required this.label,
  });

  final int exp;
  final int gold;
  final Color color;
  final String label;
}

class Quest {
  final String id;
  final String title;
  final String description;
  final QuestDifficulty difficulty;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? completedAt;

  Quest({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    this.isCompleted = false,
    DateTime? createdAt,
    this.completedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Quest copyWith({
    String? id,
    String? title,
    String? description,
    QuestDifficulty? difficulty,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return Quest(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'difficulty': difficulty.name,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory Quest.fromJson(Map<String, dynamic> json) {
    return Quest(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      difficulty: QuestDifficulty.values.firstWhere(
        (d) => d.name == json['difficulty'],
        orElse: () => QuestDifficulty.easy,
      ),
      isCompleted: json['isCompleted'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }
}
