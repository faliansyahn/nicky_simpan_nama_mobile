import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpan_nama/setting.dart';
import 'package:simpan_nama/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'pengaturan tema',
          debugShowCheckedModeBanner: false,
          home: const HalamanSetting(),
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: themeProvider.themeMode,
        );
      },
    );
  }
}