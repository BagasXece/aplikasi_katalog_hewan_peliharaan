import 'package:aplikasi_katalog_hewan_peliharaan/models/pet.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {

  final List<Pet> pets;

  const HomePage({super.key, required this.pets});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("katalog hewan peliharaan"),),
      body: ListView.builder(itemCount: pets.length, itemBuilder: (context, index) {
        final pet = pets[index];
        return Card(
          child: ListTile(
            leading: Image.asset(pet.foto, width: 50, height: 50, fit: BoxFit.cover,),
            title: Text(pet.nama),
            subtitle: Text(pet.jenis),
            onTap: () {
              
            },
          ),
        );
      }),
    );
  }
}