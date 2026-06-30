import 'package:flutter/material.dart';
import '../data/save_manager.dart';
import '../data/shop_catalog.dart';
import '../models/player_data.dart';
import '../models/skin.dart';
import '../theme/game_colors.dart';

class ShopScreen extends StatefulWidget {
  final PlayerData playerData;

  const ShopScreen({super.key, required this.playerData});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  late List<Skin> _skins;

  @override
  void initState() {
    super.initState();
    widget.playerData.addListener(_onPlayerDataChanged);
    _syncSkins();
  }

  void _onPlayerDataChanged() {
    _syncSkins();
    if (mounted) setState(() {});
  }

  void _syncSkins() {
    _skins = ShopCatalog.allSkins.map((skin) {
      skin.unlocked = widget.playerData.ownedSkins.contains(skin.id);
      return skin;
    }).toList();
  }

  @override
  void dispose() {
    widget.playerData.removeListener(_onPlayerDataChanged);
    super.dispose();
  }

  void _buySkin(Skin skin) {
    final ok = widget.playerData.buySkin(
      skin.id,
      skin.priceCash,
      skin.priceGems,
      minLevel: skin.minLevel,
    );
    if (ok) {
      SaveManager.savePlayerData(widget.playerData);
      _syncSkins();
      setState(() {});
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${skin.name} purchased!')));
    } else {
      final msg = widget.playerData.level < skin.minLevel
          ? 'Requires Level ${skin.minLevel}'
          : 'Not enough currency!';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  void _equipSkin(String id) {
    widget.playerData.equipSkin(id);
    SaveManager.savePlayerData(widget.playerData);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SHOP'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _CurrencyBadge(
                  icon: '\$',
                  amount: widget.playerData.cash,
                  color: GameColors.luggageYellow,
                ),
                const SizedBox(width: 24),
                _CurrencyBadge(
                  icon: '💎',
                  amount: widget.playerData.gems,
                  color: Colors.cyanAccent,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _skins.length,
              itemBuilder: (context, index) {
                final skin = _skins[index];
                final isOwned = widget.playerData.ownedSkins.contains(skin.id);
                final isEquipped = widget.playerData.equippedSkin == skin.id;

                return Card(
                  color: isEquipped
                      ? Colors.orange.withValues(alpha: 0.2)
                      : null,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: GameColors.playerOrange,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          skin.id[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      skin.name,
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                    subtitle: Text(
                      skin.description,
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: isEquipped
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : isOwned
                        ? OutlinedButton(
                            onPressed: () => _equipSkin(skin.id),
                            child: const Text('EQUIP'),
                          )
                        : ElevatedButton(
                            onPressed:
                                skin.minLevel <= widget.playerData.level &&
                                        (skin.priceCash > 0 ||
                                            skin.priceGems > 0)
                                    ? () => _buySkin(skin)
                                    : null,
                            child: Text(
                              widget.playerData.level < skin.minLevel
                                  ? 'Lv${skin.minLevel}'
                                  : skin.priceCash > 0
                                      ? '\$${skin.priceCash}'
                                      : '💎${skin.priceGems}',
                            ),
                          ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrencyBadge extends StatelessWidget {
  final String icon;
  final int amount;
  final Color color;

  const _CurrencyBadge({
    required this.icon,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(
            '$amount',
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
