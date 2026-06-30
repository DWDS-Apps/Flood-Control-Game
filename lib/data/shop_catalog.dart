import '../models/skin.dart';

class ShopCatalog {
  static final List<Skin> allSkins = [
    Skin(
      id: 'default',
      name: 'Business Crocodile',
      description: 'Suit and tie — ready for the boardroom.',
      priceCash: 0,
      priceGems: 0,
      minLevel: 1,
    ),
    Skin(
      id: 'tourist',
      name: 'Tourist',
      description: 'Hawaiian shirt and straw hat.',
      priceCash: 500,
      priceGems: 0,
      minLevel: 2,
    ),
    Skin(
      id: 'detective',
      name: 'Detective',
      description: 'Trench coat and fedora.',
      priceCash: 1500,
      priceGems: 0,
      minLevel: 3,
    ),
    Skin(
      id: 'lifeguard',
      name: 'Lifeguard',
      description: 'Red swim trunks and whistle.',
      priceCash: 3000,
      priceGems: 0,
      minLevel: 5,
    ),
    Skin(
      id: 'pirate',
      name: 'Pirate',
      description: 'Eye patch and pirate hat.',
      priceCash: 5000,
      priceGems: 0,
      minLevel: 8,
    ),
    Skin(
      id: 'ninja',
      name: 'Ninja',
      description: 'Stealth mode activated.',
      priceCash: 0,
      priceGems: 50,
      minLevel: 12,
    ),
    Skin(
      id: 'construction',
      name: 'Construction Worker',
      description: 'Hard hat and safety vest.',
      priceCash: 0,
      priceGems: 100,
      minLevel: 15,
    ),
    Skin(
      id: 'billionaire',
      name: 'Billionaire',
      description: 'Gold watch and top hat.',
      priceCash: 0,
      priceGems: 200,
      minLevel: 20,
    ),
  ];

  static List<Skin> getMvpSkins() {
    return allSkins.where((s) => s.minLevel <= 8).toList();
  }

  static Skin? getSkin(String id) {
    try {
      return allSkins.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }
}
