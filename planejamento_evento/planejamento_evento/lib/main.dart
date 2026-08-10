import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

import 'pages/tela_configurar.dart';

void main() {
  runApp(
    DevicePreview(
      builder: (context) => const MeuApp(),
    ),
  );
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Planejador de Evento',
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 49, 0, 133),
        ),
        useMaterial3: true,
      ),
      home: const TelaConfigurar(),
    );
  }
}
