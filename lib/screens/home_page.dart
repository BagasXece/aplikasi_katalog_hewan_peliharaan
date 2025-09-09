import 'package:aplikasi_katalog_hewan_peliharaan/models/pet.dart';
import 'package:aplikasi_katalog_hewan_peliharaan/screens/detail_page.dart';
import 'package:aplikasi_katalog_hewan_peliharaan/widgets/pet_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  final List<Pet> pets;

  const HomePage({super.key, required this.pets});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String query = "";

  @override
  Widget build(BuildContext context) {

    final filteredPets = widget.pets.where((pet) => pet.nama.toLowerCase().contains(query.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("katalog hewan peliharaan"),),
      body: Column(
        children: [
          Padding(padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: const InputDecoration(
              hintText: "Cari hewan...",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),

              )
            ),
            onChanged: (value) {
              setState(() {
                query = value;
              });
            },),
          ),

          Expanded(
            child: filteredPets.isNotEmpty ? ListView.builder(itemCount: widget.pets.length, itemBuilder: (context, index) {
              final pet = filteredPets[index];
              return PetCard(pet: pet, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(pet: pet)));
              },);
            }) : 
            const Center(child: Text("Hewan tidak ditemukan"),)
          ),
        ],
      ),
    );
  }
}