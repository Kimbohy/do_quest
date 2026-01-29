import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quest.dart';
import '../models/player_stats.dart';

class QuestRepository {
  static const String _questsKey = 'quests';
  static const String _statsKey = 'player_stats';

  Future<List<Quest>> getQuests() async {
    final prefs = await SharedPreferences.getInstance();
    final questsJson = prefs.getString(_questsKey);
    
    if (questsJson == null) return [];
    
    final List<dynamic> decoded = jsonDecode(questsJson);
    return decoded.map((json) => Quest.fromJson(json)).toList();
  }

  Future<void> saveQuests(List<Quest> quests) async {
    final prefs = await SharedPreferences.getInstance();
    final questsJson = jsonEncode(quests.map((q) => q.toJson()).toList());
    await prefs.setString(_questsKey, questsJson);
  }

  Future<void> addQuest(Quest quest) async {
    final quests = await getQuests();
    quests.add(quest);
    await saveQuests(quests);
  }

  Future<void> updateQuest(Quest quest) async {
    final quests = await getQuests();
    final index = quests.indexWhere((q) => q.id == quest.id);
    if (index != -1) {
      quests[index] = quest;
      await saveQuests(quests);
    }
  }

  Future<void> deleteQuest(String questId) async {
    final quests = await getQuests();
    quests.removeWhere((q) => q.id == questId);
    await saveQuests(quests);
  }

  Future<PlayerStats> getPlayerStats() async {
    final prefs = await SharedPreferences.getInstance();
    final statsJson = prefs.getString(_statsKey);
    
    if (statsJson == null) return PlayerStats();
    
    return PlayerStats.fromJson(jsonDecode(statsJson));
  }

  Future<void> savePlayerStats(PlayerStats stats) async {
    final prefs = await SharedPreferences.getInstance();
    final statsJson = jsonEncode(stats.toJson());
    await prefs.setString(_statsKey, statsJson);
  }
}
