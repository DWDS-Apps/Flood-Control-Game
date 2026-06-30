class Skin {
  final String id;
  final String name;
  final String description;
  final int priceCash;
  final int priceGems;
  final int minLevel;
  bool unlocked;

  Skin({
    required this.id,
    required this.name,
    required this.description,
    this.priceCash = 0,
    this.priceGems = 0,
    this.minLevel = 1,
    this.unlocked = false,
  });
}
