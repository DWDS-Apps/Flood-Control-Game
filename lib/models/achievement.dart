class Achievement {
  final String id;
  final String name;
  final String description;
  final String icon;
  bool unlocked;

  Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.unlocked = false,
  });
}
