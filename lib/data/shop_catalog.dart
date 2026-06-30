import '../models/skin.dart';

class ShopCatalog {
  static final List<Skin> allSkins = [
    Skin(
      id: 'default',
      name: 'Default Croco',
      description: 'The original Buwaya look.',
      priceCash: 0,
      priceGems: 0,
    ),
    Skin(
      id: 'tourist',
      name: 'Tourist',
      description: 'Hawaiian shirt and straw hat.',
      priceCash: 500,
      priceGems: 0,
    ),
    Skin(
      id: 'detective',
      name: 'Detective',
      description: 'Trench coat and fedora.',
      priceCash: 1500,
      priceGems: 0,
    ),
    Skin(
      id: 'lifeguard',
      name: 'Lifeguard',
      description: 'Red swim trunks and whistle.',
      priceCash: 3000,
      priceGems: 0,
    ),
    Skin(
      id: 'pirate',
      name: 'Pirate',
      description: 'Eye patch and pirate hat.',
      priceCash: 5000,
      priceGems: 0,
    ),
    Skin(
      id: 'ninja',
      name: 'Ninja',
      description: 'Stealth mode activated.',
      priceCash: 0,
      priceGems: 50,
    ),
    Skin(
      id: 'construction',
      name: 'Construction Worker',
      description: 'Hard hat and safety vest.',
      priceCash: 0,
      priceGems: 100,
    ),
    Skin(
      id: 'billionaire',
      name: 'Billionaire',
      description: 'Gold watch and top hat.',
      priceCash: 0,
      priceGems: 200,
    ),
  ];

  static Skin? getSkin(String id) {
    try {
      return allSkins.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }
}
