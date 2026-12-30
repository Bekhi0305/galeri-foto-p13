import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_info.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final configString = await rootBundle.loadString('env.json');
  final config = jsonDecode(configString);

  await Supabase.initialize(
    url: config['SUPABASE_URL'],
    publishableKey: config['SUPABASE_ANON_KEY'],
  );

  runApp(const GaleriFotoApp());
}

class GaleriFotoApp extends StatelessWidget {
  const GaleriFotoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppInfo.appTitle,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galeri Foto'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Selamat Datang di Galeri Foto',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}