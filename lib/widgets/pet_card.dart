import 'package:aplikasi_katalog_hewan_peliharaan/models/pet.dart';
import 'package:flutter/material.dart';

class PetCard extends StatelessWidget {
  final Pet pet;
  final VoidCallback? onTap;

  const PetCard({super.key, required this.pet, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Image.asset(
          pet.foto,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(
          pet.nama,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(pet.jenis),
        onTap: onTap,
      ),
    );
  }
}