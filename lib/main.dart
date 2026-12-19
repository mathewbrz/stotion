import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'apresentacao/home_tela.dart';
import 'tema/cores.dart';
import 'tema/tema.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Cores.fundo,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const StotionApp());
}

class StotionApp extends StatelessWidget {
  const StotionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stotion',
      debugShowCheckedModeBanner: false,
      theme: temaStotion(),
      home: const HomeTela(),
    );
  }
}
