enum QuestSortOption {
  createdNewest('Newest First'),
  createdOldest('Oldest First'),
  difficultyAsc('Easy → Hard'),
  difficultyDesc('Hard → Easy'),
  alphabetical('A → Z');

  const QuestSortOption(this.label);
  final String label;
}
