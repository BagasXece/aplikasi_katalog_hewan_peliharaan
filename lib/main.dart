  import 'package:aplikasi_katalog_hewan_peliharaan/models/pet.dart';
  import 'package:aplikasi_katalog_hewan_peliharaan/screens/home_page.dart';
  import 'package:flutter/material.dart';

  void main() {
    runApp(const MainApp());
  }

  class MainApp extends StatelessWidget {
    const MainApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "katalog hewan peliharaan",
        home: HomePage(pets: Pet.petList)
      );
    }
  }
