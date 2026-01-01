import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'db/database.dart';
import 'screens/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  UserDatabase database = UserDatabase();
  await database.getDatabase();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق المصادقة',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF76499C),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF76499C),
          secondary: const Color(0xFF4ABC9D),
        ),
        scaffoldBackgroundColor: const Color(0xFFF9F7FB),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}