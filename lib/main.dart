import 'package:flutter/material.dart';
import 'views/main_screen.dart';
import 'views/pet_details_view.dart';

void main() {
  runApp(const PetStoreApp());
}

class PetStoreApp extends StatelessWidget {
  const PetStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Pet Store MVC',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),

        useMaterial3: true,
      ),

      initialRoute: '/',

      routes: {
        '/': (context) =>
        const MainScreen(),

        '/details': (context) =>
        const PetDetailsView(),
      },
    );
  }
}