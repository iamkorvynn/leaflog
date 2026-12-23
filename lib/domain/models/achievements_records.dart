/// Static definition of one unlockable achievement.
class AchievementDefinition {
  const AchievementDefinition({
    required this.key,
    required this.title,
    required this.description,
    required this.target,
    required this.unitLabel,
  });

  final String key;
  final String title;
  final String description;
  final int target;
  final String unitLabel;
}

/// Progress toward one achievement.
class AchievementProgress {
  const AchievementProgress({
    required this.definition,
    required this.current,
    this.unlockedAt,
  });

  final AchievementDefinition definition;
  final int current;
  final DateTime? unlockedAt;

  bool get isUnlocked => current >= definition.target;
  double get percent =>
      definition.target <= 0 ? 1 : (current / definition.target).clamp(0, 1);
  int get remaining =>
      isUnlocked ? 0 : definition.target - current;
}

/// Persisted unlock timestamp for one achievement key.
class AchievementUnlockRecord {
  const AchievementUnlockRecord({
    required this.key,
    required this.unlockedAt,
  });

  final String key;
  final DateTime unlockedAt;
}
