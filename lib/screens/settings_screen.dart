import 'package:flutter/material.dart';
import '../audio/audio_manager.dart';
import '../models/player_data.dart';
import '../data/save_manager.dart';

class SettingsScreen extends StatefulWidget {
  final PlayerData playerData;

  const SettingsScreen({super.key, required this.playerData});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _soundEnabled;
  late bool _musicEnabled;

  @override
  void initState() {
    super.initState();
    _soundEnabled = widget.playerData.soundEnabled;
    _musicEnabled = widget.playerData.musicEnabled;
  }

  Future<void> _toggleSound(bool value) async {
    setState(() => _soundEnabled = value);
    widget.playerData.soundEnabled = value;
    final audio = AudioManager();
    await audio.setSoundEnabled(value);
    await SaveManager.savePlayerData(widget.playerData);
  }

  Future<void> _toggleMusic(bool value) async {
    setState(() => _musicEnabled = value);
    widget.playerData.musicEnabled = value;
    final audio = AudioManager();
    await audio.setMusicEnabled(value);
    if (!value) audio.stopBgm();
    await SaveManager.savePlayerData(widget.playerData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SETTINGS'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _SettingsTile(
              icon: Icons.volume_up,
              title: 'Sound Effects',
              value: _soundEnabled,
              onChanged: _toggleSound,
            ),
            const Divider(height: 32),
            _SettingsTile(
              icon: Icons.music_note,
              title: 'Music',
              value: _musicEnabled,
              onChanged: _toggleMusic,
            ),
            const Spacer(),
            Text(
              'v1.0.0',
              style: TextStyle(color: Colors.white24, fontFamily: 'monospace'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70),
        const SizedBox(width: 16),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 16,
            color: Colors.white,
          ),
        ),
        const Spacer(),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }
}
