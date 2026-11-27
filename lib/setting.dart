import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simpan_nama/theme.dart';

class HalamanSetting extends StatefulWidget {
  const HalamanSetting({super.key});

  @override
  State<HalamanSetting> createState() => _HalamanSettingState();
}

class _HalamanSettingState extends State<HalamanSetting> {
  final _controller = TextEditingController();
  String _namaTersimpan = '';

  @override
  void initState() {
    super.initState();
    _muatNama();
  }

  Future<void> _muatNama() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _namaTersimpan = prefs.getString('nama') ?? '';
    });
  }

  Future<void> _simpanNama() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nama', _controller.text);
    setState(() {
      _namaTersimpan = _controller.text;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    return Scaffold(
      appBar: AppBar(
        leading: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
        title: const Text('pengaturan tema'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(50),
                  child: Column(
                    children: [
                      Icon(
                        isDark ? Icons.dark_mode : Icons.light_mode,
                        size: 65,
                        color: isDark
                            ? const Color.fromARGB(255, 244, 131, 2)
                            : const Color.fromARGB(255, 255, 230, 68),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        isDark ? 'Mode gelap aktif' : 'mode terang aktif',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: SwitchListTile(
                  secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                  title: const Text('mode gelap'),
                  subtitle: Text(isDark ? 'aktif' : 'nonaktif'),
                  value: isDark,
                  onChanged: (value) {
                    Provider.of<ThemeProvider>(context, listen: false)
                        .toggelTheme(value);
                  },
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextField(
                        controller: _controller,
                        decoration: const InputDecoration(labelText: 'Nama'),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _simpanNama,
                        child: const Text('Simpan'),
                      ),
                      const SizedBox(height: 12),
                      Text(_namaTersimpan.isEmpty
                          ? 'Belum ada nama'
                          : 'Halo, $_namaTersimpan'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}