class Skin {
  final String id;
  final String name;
  final String description;
  final int priceCash;
  final int priceGems;
  bool unlocked;

  Skin({
    required this.id,
    required this.name,
    required this.description,
    this.priceCash = 0,
    this.priceGems = 0,
    this.unlocked = false,
  });
}
