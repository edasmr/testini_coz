import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens/class_selection_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Testini Çöz',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ClassSelectionPage(),
    );
  }
}
