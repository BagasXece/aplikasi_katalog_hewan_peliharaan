class Pet {
  String nama;
  String jenis;
  String foto;
  String karakteristik;
  String tipsMerawat;

  Pet({
    required this.nama,
    required this.jenis,
    required this.foto,
    required this.karakteristik,
    required this.tipsMerawat
  });

  static List<Pet> petList = [
    Pet(nama: "kucing", jenis: "binatang lucu", foto: "assets/images/kucing.jpg", karakteristik: "suka memakan daging", tipsMerawat: "wwwwwww"),
    Pet(nama: "tupai", jenis: "binatang lucu", foto: "assets/images/tupai.jpg", karakteristik: "suka memakan daging", tipsMerawat: "wwwwwww"),
    Pet(nama: "anjing", jenis: "binatang lucu", foto: "assets/images/anjing.jpg", karakteristik: "suka memakan daging", tipsMerawat: "wwwwwww"),
    Pet(nama: "hamster", jenis: "binatang lucu", foto: "assets/images/hamster.jpg", karakteristik: "suka memakan daging", tipsMerawat: "wwwwwww"),
    Pet(nama: "ayam", jenis: "binatang lucu", foto: "assets/images/ayam.jpg", karakteristik: "suka memakan daging", tipsMerawat: "wwwwwww"),
  ];
}