import 'package:aplikasi_katalog_hewan_peliharaan/models/pet.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final Pet pet;

  const DetailPage({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pet.nama),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                pet.foto,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16,),

            Text(
              pet.nama,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 12,),

            Text(
              "Jenis: ${pet.jenis}",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12,),

            const Text(
              "Karakteristik:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),
            ),
            Text(pet.karakteristik),
            const SizedBox(height: 12,),

            Text(
              "Tips Merawat ${pet.nama}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(pet.tipsMerawat)
          ],
        ),
      ),
    );
  }
}